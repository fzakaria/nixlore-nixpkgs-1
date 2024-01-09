From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: protoc-gen-dart
Date: Tue, 09 Jan 2024 09:18:06 +0000
Message-ID: <279772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279772
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *protoc-gen-dart*

### Build log

```
rror: builder for '/nix/store/wjwgy7jjixnwr84g4mwx61hzb4biw1zy-protoc-gen-dart-3.1.0.drv' failed with exit code 64;
       last 100 log lines:
       >  - 'Object' is from 'dart:core'.
       > Try correcting the name to the name of an existing getter, or defining a getter or field named 'lengthDelimited'.
       >       if (!_areListsEqual(o.lengthDelimited[i], lengthDelimited[i])) {
       >                             ^^^^^^^^^^^^^^^
       > /nix/store/h5glcfcx77gw5iv0waa5nsaxcijbnqz4-source/protobuf/lib/src/protobuf/unknown_field_set.dart:237:27: Error: The getter 'varints' isn't defined for the class 'Object'.
       >  - 'Object' is from 'dart:core'.
       > Try correcting the name to the name of an existing getter, or defining a getter or field named 'varints'.
       >     if (!_areListsEqual(o.varints, varints)) return false;
       >                           ^^^^^^^
       > /nix/store/h5glcfcx77gw5iv0waa5nsaxcijbnqz4-source/protobuf/lib/src/protobuf/unknown_field_set.dart:238:27: Error: The getter 'fixed32s' isn't defined for the class 'Object'.
       >  - 'Object' is from 'dart:core'.
       > Try correcting the name to the name of an existing getter, or defining a getter or field named 'fixed32s'.
       >     if (!_areListsEqual(o.fixed32s, fixed32s)) return false;
       >                           ^^^^^^^^
       > /nix/store/h5glcfcx77gw5iv0waa5nsaxcijbnqz4-source/protobuf/lib/src/protobuf/unknown_field_set.dart:239:27: Error: The getter 'fixed64s' isn't defined for the class 'Object'.
       >  - 'Object' is from 'dart:core'.
       > Try correcting the name to the name of an existing getter, or defining a getter or field named 'fixed64s'.
       >     if (!_areListsEqual(o.fixed64s, fixed64s)) return false;
       >                           ^^^^^^^^
       > /nix/store/h5glcfcx77gw5iv0waa5nsaxcijbnqz4-source/protobuf/lib/src/protobuf/unknown_field_set.dart:240:27: Error: The getter 'groups' isn't defined for the class 'Object'.
       >  - 'Object' is from 'dart:core'.
       > Try correcting the name to the name of an existing getter, or defining a getter or field named 'groups'.
       >     if (!_areListsEqual(o.groups, groups)) return false;
       >                           ^^^^^^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int32.dart:67:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int32? tryParseRadix(String source, int radix) =>
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int32.dart:71:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int32? _parseRadix(String s, int radix, bool throwOnError) {
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int32.dart:130:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int32? tryParseInt(String source) => _parseRadix(source, 10, false);
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int32.dart:162:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int32? tryParseHex(String source) => _parseRadix(source, 16, false);
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int32.dart:50:56: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >       _parseRadix(source, u.validateRadix(radix), true)!;
       >                                                        ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int32.dart:114:72: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int32 parseInt(String source) => _parseRadix(source, 10, true)!;
       >                                                                        ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int32.dart:146:72: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int32 parseHex(String source) => _parseRadix(source, 16, true)!;
       >                                                                        ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:95:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int64? tryParseRadix(String source, int radix) =>
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:98:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int64? _parseRadix(String s, int radix, bool throwOnError) {
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:169:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int64? tryParseInt(String source) => _parseRadix(source, 10, false);
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:201:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int64? tryParseHex(String source) => _parseRadix(source, 16, false);
       >               ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:78:56: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >       _parseRadix(source, u.validateRadix(radix), true)!;
       >                                                        ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:153:72: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int64 parseInt(String source) => _parseRadix(source, 10, true)!;
       >                                                                        ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:185:72: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   static Int64 parseHex(String source) => _parseRadix(source, 16, true)!;
       >                                                                        ^
       > /nix/store/k0hxyp75cdwa76f1bjy6ky7n1iflkwi9-pub-fixnum-1.1.0/lib/src/int64.dart:525:10: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >     Int64? o;
       >          ^
       > /nix/store/r73l65b8r0i1s90hv862z2c2ki626jfi-pub-meta-1.9.1/lib/meta.dart:421:15: Error: Null safety is disabled for this library.
       > Try removing the package language version or setting the language version to 2.10 or higher.
       >   final String? parameterDefined;
       >               ^
       > /nix/store/r73l65b8r0i1s90hv862z2c2ki626jfi-pub-meta-1.9.1/lib/meta.dart:437:27: Error: 'required' isn't a type.
       >   const UseResult.unless({required this.parameterDefined, this.reason = ''});
       >                           ^^^^^^^^
       > /nix/store/r73l65b8r0i1s90hv862z2c2ki626jfi-pub-meta-1.9.1/lib/meta.dart:315:16: Context: This isn't a type.
       > const Required required = Required();
       >                ^^^^^^^^
       > lib/indenting_writer.dart:162:22: Warning: Operand of null-aware operation '!' has type 'String' which excludes null.
       >       ..sourceFile = _sourceFile!
       >                      ^
       > Error: AOT compilation failed
       > Generating AOT kernel dill failed!
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@lelgenio

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/119x982qpysqmylk7ma524rimnvnpxl9-source
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279772
