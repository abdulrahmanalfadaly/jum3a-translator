# OkHttp and coroutines ship their own R8 rules.

# Anthropic's Java SDK (Claude) reads and writes JSON with Jackson through reflection: keep its model
# classes and Jackson intact so requests and responses survive code shrinking.
-keep class com.anthropic.** { *; }
-keep class com.fasterxml.jackson.** { *; }
-keep class kotlin.Metadata { *; }
-keepattributes Signature, InnerClasses, EnclosingMethod, *Annotation*, RuntimeVisibleAnnotations, RuntimeVisibleParameterAnnotations
-dontwarn com.fasterxml.jackson.**
-dontwarn com.anthropic.**
-dontwarn java.beans.**
-dontwarn org.slf4j.**

# Optional parts of the SDK (tracing, schema generation) reference classes Android doesn't have; never used here.
-dontwarn com.google.auto.value.AutoValue
-dontwarn java.lang.reflect.AnnotatedParameterizedType
-dontwarn java.lang.reflect.AnnotatedType
