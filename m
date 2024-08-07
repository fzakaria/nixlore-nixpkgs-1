From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swift (on 24.05, x86_64-darwin)
Date: Wed, 07 Aug 2024 22:47:41 +0000
Message-ID: <333107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333107
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build swift on 24.05 on x86_64-darwin

### Build log

https://hydra.nixos.org/build/268709939
```
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:54:46: error: function definition declared 'typedef'
typedef CF_CLOSED_ENUM(uint32_t, CGRectEdge) {
                                             ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:5: error: use of undeclared identifier 'CGRectMinXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:67: error: expected ';' after expression
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                                  ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:21: error: use of undeclared identifier 'CGRectMinYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:37: error: use of undeclared identifier 'CGRectMaxXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:53: error: use of undeclared identifier 'CGRectMaxYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:213:42: error: unknown type name 'CGRectEdge'
    CGRect *  remainder, CGFloat amount, CGRectEdge edge)
                                         ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h:385:37: error: expected ';' after top level declarator
typedef CFStringRef CGPDFTagProperty CF_TYPED_ENUM;
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/lib/swift/CoreGraphics.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreGraphics'
@_exported import CoreGraphics
                  ^
/nix/store/gc228y1pn0kl987vvx3j1ja6gg6s6xpd-apple-framework-Foundation-11.0.0/lib/swift/Foundation.swiftmodule/x86_64-apple-macos.swiftinterface:6:8: error: failed to build module 'CoreGraphics'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import CoreGraphics
       ^
/tmp/nix-build-swift-5.8.drv-0/src/swift/stdlib/private/StdlibUnittest/StdlibUnittest.swift:20:8: error: failed to build module 'Foundation'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import Foundation
       ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:54:46: error: function definition declared 'typedef'
typedef CF_CLOSED_ENUM(uint32_t, CGRectEdge) {
                                             ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:5: error: use of undeclared identifier 'CGRectMinXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:67: error: expected ';' after expression
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                                  ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:21: error: use of undeclared identifier 'CGRectMinYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:37: error: use of undeclared identifier 'CGRectMaxXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:53: error: use of undeclared identifier 'CGRectMaxYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:213:42: error: unknown type name 'CGRectEdge'
    CGRect *  remainder, CGFloat amount, CGRectEdge edge)
                                         ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h:385:37: error: expected ';' after top level declarator
typedef CFStringRef CGPDFTagProperty CF_TYPED_ENUM;
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/lib/swift/CoreGraphics.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreGraphics'
@_exported import CoreGraphics
                  ^
/nix/store/gc228y1pn0kl987vvx3j1ja6gg6s6xpd-apple-framework-Foundation-11.0.0/lib/swift/Foundation.swiftmodule/x86_64-apple-macos.swiftinterface:6:8: error: failed to build module 'CoreGraphics'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import CoreGraphics
       ^
[1327/1357] Generating /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftmodule
FAILED: lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftmodule lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftdoc lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftinterface /tmp/nix-build-swift-5.8.drv-0/build/swift/lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftmodule /tmp/nix-build-swift-5.8.drv-0/build/swift/lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftdoc /tmp/nix-build-swift-5.8.drv-0/build/swift/lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftinterface 
cd /tmp/nix-build-swift-5.8.drv-0/build/swift/stdlib/private/StdlibUnittest && /nix/store/pwji119d35n9izf79pj0rhp6cl17x1x6-cmake-3.29.2/bin/cmake -E remove -f /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftmodule /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftdoc /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftinterface && /nix/store/pwji119d35n9izf79pj0rhp6cl17x1x6-cmake-3.29.2/bin/cmake -E make_directory /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx/StdlibUnittest.swiftmodule && /nix/store/7m3ii30148dwjmfvl9w0m51idnv3y91m-python3-3.11.9/bin/python3.11 /private/tmp/nix-build-swift-5.8.drv-0/src/swift/utils/line-directive @/tmp/nix-build-swift-5.8.drv-0/build/swift/stdlib/private/StdlibUnittest/4424000c62f3fb90995f6fdad5ca275755ba3a57.txt -- /tmp/nix-build-swift-5.8.drv-0/build/swift/./bin/swiftc -emit-module -o /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftmodule -avoid-emit-module-source-info -sdk /nix/store/hghkvdg9xnwvgcxbiqdik56fhvg7844d-SDKs/MacOSX10.15.sdk -target x86_64-apple-macosx10.13 -resource-dir /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift -F/nix/store/hghkvdg9xnwvgcxbiqdik56fhvg7844d-SDKs/MacOSX10.15.sdk/../../../Developer/Library/Frameworks -O -D SWIFT_ENABLE_EXPERIMENTAL_CONCURRENCY -D SWIFT_ENABLE_EXPERIMENTAL_DISTRIBUTED -D SWIFT_ENABLE_EXPERIMENTAL_DIFFERENTIABLE_PROGRAMMING -D SWIFT_ENABLE_EXPERIMENTAL_STRING_PROCESSING -D SWIFT_RUNTIME_OS_VERSIONING -D SWIFT_STDLIB_ENABLE_UNICODE_DATA -D SWIFT_STDLIB_ENABLE_VECTOR_TYPES -D SWIFT_STDLIB_HAS_COMMANDLINE -D SWIFT_STDLIB_HAS_STDIN -D SWIFT_STDLIB_HAS_ENVIRON -Xcc -DSWIFT_STDLIB_HAS_ENVIRON -D SWIFT_THREADING_DARWIN -tools-directory /tmp/nix-build-swift-5.8.drv-0/build/llvm/./bin -module-cache-path /tmp/nix-build-swift-5.8.drv-0/build/swift/./module-cache -no-link-objc-runtime -enable-library-evolution -library-level api -Xfrontend -require-explicit-availability=ignore -Xfrontend -enforce-exclusivity=unchecked -D SWIFT_ENABLE_REFLECTION -module-name StdlibUnittest -swift-version 5 -runtime-compatibility-version none -disable-autolinking-runtime-compatibility-dynamic-replacements -Xfrontend -disable-autolinking-runtime-compatibility-concurrency -Xfrontend -disable-objc-attr-requires-foundation-module -DSWIFT_ENABLE_REFLECTION -warn-implicit-overrides -Xfrontend -enable-ossa-modules -Xfrontend -enable-lexical-lifetimes=false -Xfrontend -disable-implicit-concurrency-module-import -Xfrontend -disable-implicit-string-processing-module-import -Xfrontend -disable-implicit-string-processing-module-import -Xfrontend -prespecialize-generic-metadata -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 9999:macOS\ 9999,\ iOS\ 9999,\ watchOS\ 9999,\ tvOS\ 9999 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.0:macOS\ 10.14.4,\ iOS\ 12.2,\ watchOS\ 5.2,\ tvOS\ 12.2 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.1:macOS\ 10.15,\ iOS\ 13.0,\ watchOS\ 6.0,\ tvOS\ 13.0 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.2:macOS\ 10.15.4,\ iOS\ 13.4,\ watchOS\ 6.2,\ tvOS\ 13.4 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.3:macOS\ 11.0,\ iOS\ 14.0,\ watchOS\ 7.0,\ tvOS\ 14.0 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.4:macOS\ 11.3,\ iOS\ 14.5,\ watchOS\ 7.4,\ tvOS\ 14.5 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.5:macOS\ 12.0,\ iOS\ 15.0,\ watchOS\ 8.0,\ tvOS\ 15.0 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.6:macOS\ 12.3,\ iOS\ 15.4,\ watchOS\ 8.5,\ tvOS\ 15.4 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.7:macOS\ 13.0,\ iOS\ 16.0,\ watchOS\ 9.0,\ tvOS\ 16.0 -Xfrontend -define-availability -Xfrontend SwiftStdlib\ 5.8:macOS\ 13.3,\ iOS\ 16.4,\ watchOS\ 9.4,\ tvOS\ 16.4 -Xfrontend -target-min-inlining-version -Xfrontend min -module-link-name swiftStdlibUnittest -whole-module-optimization -save-optimization-record=bitstream -parse-as-library -resource-dir /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift -I /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx -emit-module-interface-path /tmp/nix-build-swift-5.8.drv-0/build/swift/./lib/swift/macosx/StdlibUnittest.swiftmodule/x86_64-apple-macos.swiftinterface -Xfrontend -experimental-skip-non-inlinable-function-bodies @/tmp/nix-build-swift-5.8.drv-0/build/swift/stdlib/private/StdlibUnittest/4424000c62f3fb90995f6fdad5ca275755ba3a57.txt
<unknown>:0: warning: -link-objc-runtime is no longer supported on Apple platforms
<unknown>:0: warning: overriding '-mmacos-version-min=10.15' option with '-target x86_64-apple-macosx10.13'
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:54:46: error: function definition declared 'typedef'
typedef CF_CLOSED_ENUM(uint32_t, CGRectEdge) {
                                             ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:5: error: use of undeclared identifier 'CGRectMinXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:67: error: expected ';' after expression
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                                  ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:21: error: use of undeclared identifier 'CGRectMinYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:37: error: use of undeclared identifier 'CGRectMaxXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:53: error: use of undeclared identifier 'CGRectMaxYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:213:42: error: unknown type name 'CGRectEdge'
    CGRect *  remainder, CGFloat amount, CGRectEdge edge)
                                         ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h:385:37: error: expected ';' after top level declarator
typedef CFStringRef CGPDFTagProperty CF_TYPED_ENUM;
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/lib/swift/CoreGraphics.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreGraphics'
@_exported import CoreGraphics
                  ^
/nix/store/gc228y1pn0kl987vvx3j1ja6gg6s6xpd-apple-framework-Foundation-11.0.0/lib/swift/Foundation.swiftmodule/x86_64-apple-macos.swiftinterface:6:8: error: failed to build module 'CoreGraphics'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import CoreGraphics
       ^
/tmp/nix-build-swift-5.8.drv-0/src/swift/stdlib/private/StdlibUnittest/StdlibUnittest.swift:20:8: error: failed to build module 'Foundation'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import Foundation
       ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:54:46: error: function definition declared 'typedef'
typedef CF_CLOSED_ENUM(uint32_t, CGRectEdge) {
                                             ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:5: error: use of undeclared identifier 'CGRectMinXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:67: error: expected ';' after expression
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                                  ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:21: error: use of undeclared identifier 'CGRectMinYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:37: error: use of undeclared identifier 'CGRectMaxXEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:55:53: error: use of undeclared identifier 'CGRectMaxYEdge'; did you mean 'CGRectEdge'?
    CGRectMinXEdge, CGRectMinYEdge, CGRectMaxXEdge, CGRectMaxYEdge
                                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h:213:42: error: unknown type name 'CGRectEdge'
    CGRect *  remainder, CGFloat amount, CGRectEdge edge)
                                         ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h:385:37: error: expected ';' after top level declarator
typedef CFStringRef CGPDFTagProperty CF_TYPED_ENUM;
                                    ^
/nix/store/vfl1zbbz5f2pyl2klpr8igllg0frndcd-apple-framework-CoreGraphics-11.0.0/lib/swift/CoreGraphics.swiftmodule/x86_64-apple-macos.swiftinterface:4:19: error: could not build Objective-C module 'CoreGraphics'
@_exported import CoreGraphics
                  ^
/nix/store/gc228y1pn0kl987vvx3j1ja6gg6s6xpd-apple-framework-Foundation-11.0.0/lib/swift/Foundation.swiftmodule/x86_64-apple-macos.swiftinterface:6:8: error: failed to build module 'CoreGraphics'; this SDK is not supported by the compiler (the SDK is built with 'Apple Swift version 5.3.1 (swiftlang-1200.2.41 clang-1200.0.32.8)', while this compiler is 'Swift version 5.8 (swift-5.8-RELEASE)'). Please select a toolchain which matches the SDK.
import CoreGraphics
       ^
[1328/1357] Compiling /tmp/nix-build-swift-5.8.drv-0/build/swift/stdlib/public/StringProcessing//OSX/x86_64/_StringProcessing.o
<unknown>:0: warning: -link-objc-runtime is no longer supported on Apple platforms
<unknown>:0: warning: overriding '-mmacos-version-min=10.15' option with '-target x86_64-apple-macosx10.13'
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/ByteCodeGen.swift:144:5: warning: switch covers known cases, but 'AST.Reference.Kind' may have additional unknown values
    switch ref.kind {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/ByteCodeGen.swift:639:5: warning: switch covers known cases, but 'AST.Quantification.Kind' may have additional unknown values
    switch updatedKind {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/ConsumerInterface.swift:283:5: warning: switch covers known cases, but 'AST.Atom.Kind' may have additional unknown values
    switch kind {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/ConsumerInterface.swift:613:7: warning: switch covers known cases, but 'AST.Atom.CharacterProperty.Kind' may have additional unknown values
      switch kind {
      ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/ConsumerInterface.swift:705:5: warning: switch covers known cases, but 'Unicode.BinaryProperty' may have additional unknown values
    switch self {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/ConsumerInterface.swift:871:5: warning: switch covers known cases, but 'Unicode.POSIXProperty' may have additional unknown values
    switch self {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/ConsumerInterface.swift:918:5: warning: switch covers known cases, but 'Unicode.ExtendedGeneralCategory' may have additional unknown values
    switch self {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/Engine/InstPayload.swift:410:5: warning: switch covers known cases, but 'AST.Quantification.Kind' may have additional unknown values
    switch kind {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/MatchingOptions.swift:165:7: warning: switch covers known cases, but 'AST.MatchingOption.Kind' may have additional unknown values
      switch astKind {
      ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/PrintAsPattern.swift:1052:5: warning: switch covers known cases, but 'AST.Atom.Kind' may have additional unknown values
    switch kind {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/PrintAsPattern.swift:1110:5: warning: switch covers known cases, but 'AST.Quantification.Amount' may have additional unknown values
    switch self {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/PrintAsPattern.swift:1133:5: warning: switch covers known cases, but 'AST.Quantification.Kind' may have additional unknown values
    switch self {
    ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/Regex/ASTConversion.swift:40:7: warning: switch covers known cases, but 'AST.Node' may have additional unknown values
      switch self {
      ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/Regex/ASTConversion.swift:137:9: warning: switch covers known cases, but 'AST.CustomCharacterClass.SetOp' may have additional unknown values
        switch op.value {
        ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/Regex/ASTConversion.swift:115:7: warning: switch covers known cases, but 'AST.CustomCharacterClass.Member' may have additional unknown values
      switch member {
      ^
/private/tmp/nix-build-swift-5.8.drv-0/src/swift-experimental-string-processing/Sources/_StringProcessing/Regex/DSLTree.swift:648:7: warning: switch covers known cases, but 'AST.AbsentFunction.Kind' may have additional unknown values
      switch abs.ast.kind {
      ^
ninja: build stopped: subcommand failed.

```
### Additional context

Also failing on master, but differently (see https://github.com/NixOS/nixpkgs/issues/327836)

aarch64-darwin is succeeding

### Notify maintainers

@dtzWill @trepetti @dduan @Trundle @stephank

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333107
