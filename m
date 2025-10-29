From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opencv4Full: init at 4.12.0
Date: Wed, 29 Oct 2025 04:31:02 +0000
Message-ID: <357067.c3459584420@nixpkgs.nixlore.dev>
In-Reply-To: <357067@nixpkgs.nixlore.dev>
References: <357067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357067#issuecomment-3459584420
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 357067`
Commit: [`b39886f95f03ddf2b5b9267858602dd64d117022`](https://github.com/NixOS/nixpkgs/commit/b39886f95f03ddf2b5b9267858602dd64d117022) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b39886f95f03ddf2b5b9267858602dd64d117022..pull/357067/head))
Merge: [`9209977538ea2c58407e7cb3d289aeafb1af393b`](https://github.com/NixOS/nixpkgs/commit/9209977538ea2c58407e7cb3d289aeafb1af393b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18893011038

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests

---

Error logs: `x86_64-linux`

python312Packages.opencv4Full
<pre>/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccoPYou1.ltrans39.ltrans.o: in function `cv::utils::trace::details::parallelForAttachNestedRegion(cv::utils::trace::details::Region const&amp;)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details29parallelForAttachNestedRegionERKNS2_6RegionE+0x46): undefined reference to `__itt_relation_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccoPYou1.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, char const*)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEPKc+0xb3): undefined reference to `__itt_metadata_str_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEPKc+0x14b): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccoPYou1.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, int)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEi+0xa3): undefined reference to `__itt_metadata_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEi+0x139): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccoPYou1.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, long)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEl+0xb3): undefined reference to `__itt_metadata_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEl+0x149): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccoPYou1.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, double)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEd+0xb3): undefined reference to `__itt_metadata_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEd+0x149): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccoPYou1.ltrans39.ltrans.o: in function `cv::utils::trace::details::TraceManager::~TraceManager()&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details12TraceManagerD2Ev+0xbe3): undefined reference to `__itt_region_end_ptr__3_0&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [modules/core/CMakeFiles/opencv_core.dir/build.make:1895: lib/libopencv_core.so.4.12.0] Error 1
make[1]: *** [CMakeFiles/Makefile2:4736: modules/core/CMakeFiles/opencv_core.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

python313Packages.opencv4Full
<pre>/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccussVn5.ltrans39.ltrans.o: in function `cv::utils::trace::details::parallelForAttachNestedRegion(cv::utils::trace::details::Region const&amp;)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details29parallelForAttachNestedRegionERKNS2_6RegionE+0x46): undefined reference to `__itt_relation_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccussVn5.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, char const*)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEPKc+0xb3): undefined reference to `__itt_metadata_str_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEPKc+0x14b): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccussVn5.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, int)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEi+0xa3): undefined reference to `__itt_metadata_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEi+0x139): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccussVn5.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, long)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEl+0xb3): undefined reference to `__itt_metadata_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEl+0x149): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccussVn5.ltrans39.ltrans.o: in function `cv::utils::trace::details::traceArg(cv::utils::trace::details::TraceArg const&amp;, double)&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEd+0xb3): undefined reference to `__itt_metadata_add_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: &lt;artificial&gt;:(.text._ZN2cv5utils5trace7details8traceArgERKNS2_8TraceArgEd+0x149): undefined reference to `__itt_string_handle_create_ptr__3_0&#x27;
/nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: /build/ccussVn5.ltrans39.ltrans.o: in function `cv::utils::trace::details::TraceManager::~TraceManager()&#x27;:
&lt;artificial&gt;:(.text._ZN2cv5utils5trace7details12TraceManagerD2Ev+0xbe3): undefined reference to `__itt_region_end_ptr__3_0&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [modules/core/CMakeFiles/opencv_core.dir/build.make:1895: lib/libopencv_core.so.4.12.0] Error 1
make[1]: *** [CMakeFiles/Makefile2:4736: modules/core/CMakeFiles/opencv_core.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python312Packages.opencv4Full
- python312Packages.opencv4Full.cxxdev
- python312Packages.opencv4Full.package_tests
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
