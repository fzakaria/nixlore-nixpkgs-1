From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Mon, 19 May 2025 19:40:49 +0000
Message-ID: <383648.c2892091077@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2892091077
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas here's the diff

diff
Note that I had to reorder the files by hash rather than path as it seems macOS `sort` is using a different algorithm.
```diff
diff --git a/node_module_hashes b/node_module_hashes
index b12aed50b2bb..2410b69d3992 100644
--- a/node_module_hashes
+++ b/node_module_hashes
@@ -431 +431 @@
-./build/node_modules/.package-lock.json c15075713c9f1087c7956f6e309f9a3cbe48922d
+./build/node_modules/.package-lock.json 7c36927b5dc4d0d34180250072c6a820c037ecd1
@@ -6261,3 +6261,3 @@
-./build/node_modules/@esbuild/darwin-arm64/bin/esbuild 97591df616ebb4ef870e60561cba899272bb7faa
-./build/node_modules/@esbuild/darwin-arm64/package.json b0a5f5d61814095566077d3a4615871f35e158c4
-./build/node_modules/@esbuild/darwin-arm64/README.md e5973171c24a4dc3e74681358befbb03f6392f93
+./build/node_modules/@esbuild/linux-x64/bin/esbuild de45d4e6baec0995ffdf0172bc6bbec5043a182a
+./build/node_modules/@esbuild/linux-x64/package.json 99c4e6add2206e1f3d4cd42266478490da21cbfe
+./build/node_modules/@esbuild/linux-x64/README.md 13aebb87d75c7566a74efb2f497648c45197280f
@@ -8122,6 +8121,0 @@
-./build/node_modules/fsevents/fsevents.d.ts 4a34485f4674a0532f43fcd742419d73ee5edf9f
-./build/node_modules/fsevents/fsevents.js 3e88cf9aaf616d665648c8f0de0202615227b0c7
-./build/node_modules/fsevents/fsevents.node e73e5bf267a38e2f1d4276bd71ccb06e58e62c1c
-./build/node_modules/fsevents/LICENSE ec92320664e24cfb1fd63498769b127ce64726f5
-./build/node_modules/fsevents/package.json 583a70fa68dce7a6848a1c9c13a4898db877a4cf
-./build/node_modules/fsevents/README.md 2ed45bdd2bce0c7a32672a3655636ce82cdccb8a
@@ -31402,8 +31396,12 @@
-./extensions/node_modules/.package-lock.json a81cc67d4144671810a2c1c7e9b5ff16d670a3ab
-./extensions/node_modules/@esbuild/darwin-arm64/bin/esbuild 97591df616ebb4ef870e60561cba899272bb7faa
-./extensions/node_modules/@esbuild/darwin-arm64/package.json b0a5f5d61814095566077d3a4615871f35e158c4
-./extensions/node_modules/@esbuild/darwin-arm64/README.md e5973171c24a4dc3e74681358befbb03f6392f93
-./extensions/node_modules/@parcel/watcher-darwin-arm64/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
-./extensions/node_modules/@parcel/watcher-darwin-arm64/package.json cde6c26285658b89ce3b44079899ef6de6220c94
-./extensions/node_modules/@parcel/watcher-darwin-arm64/README.md 67db4e325f863885308ea13165ec7147af246365
-./extensions/node_modules/@parcel/watcher-darwin-arm64/watcher.node 05ac5feed6b995165ecca4ed441f70e01d66d867
+./extensions/node_modules/.package-lock.json 45c67292fa7bf6b10e7b718cc4fc64ddbdcd531e
+./extensions/node_modules/@esbuild/linux-x64/bin/esbuild de45d4e6baec0995ffdf0172bc6bbec5043a182a
+./extensions/node_modules/@esbuild/linux-x64/package.json 99c4e6add2206e1f3d4cd42266478490da21cbfe
+./extensions/node_modules/@esbuild/linux-x64/README.md 13aebb87d75c7566a74efb2f497648c45197280f
+./extensions/node_modules/@parcel/watcher-linux-x64-glibc/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
+./extensions/node_modules/@parcel/watcher-linux-x64-glibc/package.json b68af5af73abe94ce13b7eac62fbd33fde9c93a3
+./extensions/node_modules/@parcel/watcher-linux-x64-glibc/README.md 436c3282e6d9276479690c63c01cdac8a947f252
+./extensions/node_modules/@parcel/watcher-linux-x64-glibc/watcher.node a92e6357173cf8e03c7741d68caed3c8cf9bed5e
+./extensions/node_modules/@parcel/watcher-linux-x64-musl/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
+./extensions/node_modules/@parcel/watcher-linux-x64-musl/package.json 18cc5406b48d8aa981a6cd01f0bffa4708925eb3
+./extensions/node_modules/@parcel/watcher-linux-x64-musl/README.md 1a555fbeb766e8635f80dc598b91548efbf2cf52
+./extensions/node_modules/@parcel/watcher-linux-x64-musl/watcher.node 334819f92958ed79457a3d1eb9b2b0bd414ccdd5
@@ -37101 +37099 @@
-./node_modules/.package-lock.json 1510fc402329a0c5daf866d4ffef858ad76f5170
+./node_modules/.package-lock.json 3116ba4ce8d1ccf9c326f5018e01b3c69b66ff33
@@ -41595,4 +41593,8 @@
-./node_modules/@parcel/watcher-darwin-arm64/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
-./node_modules/@parcel/watcher-darwin-arm64/package.json cde6c26285658b89ce3b44079899ef6de6220c94
-./node_modules/@parcel/watcher-darwin-arm64/README.md 67db4e325f863885308ea13165ec7147af246365
-./node_modules/@parcel/watcher-darwin-arm64/watcher.node 05ac5feed6b995165ecca4ed441f70e01d66d867
+./node_modules/@parcel/watcher-linux-x64-glibc/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
+./node_modules/@parcel/watcher-linux-x64-glibc/package.json b68af5af73abe94ce13b7eac62fbd33fde9c93a3
+./node_modules/@parcel/watcher-linux-x64-glibc/README.md 436c3282e6d9276479690c63c01cdac8a947f252
+./node_modules/@parcel/watcher-linux-x64-glibc/watcher.node a92e6357173cf8e03c7741d68caed3c8cf9bed5e
+./node_modules/@parcel/watcher-linux-x64-musl/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
+./node_modules/@parcel/watcher-linux-x64-musl/package.json 18cc5406b48d8aa981a6cd01f0bffa4708925eb3
+./node_modules/@parcel/watcher-linux-x64-musl/README.md 1a555fbeb766e8635f80dc598b91548efbf2cf52
+./node_modules/@parcel/watcher-linux-x64-musl/watcher.node 334819f92958ed79457a3d1eb9b2b0bd414ccdd5
@@ -51977,6 +51978,0 @@
-./node_modules/fsevents/fsevents.d.ts 4a34485f4674a0532f43fcd742419d73ee5edf9f
-./node_modules/fsevents/fsevents.js 5e97e28fb45149790a7fff279b84cf35a45c6be9
-./node_modules/fsevents/fsevents.node 02f2907a8c8845cf59f87bcb1a58a74fc2b30247
-./node_modules/fsevents/LICENSE ec92320664e24cfb1fd63498769b127ce64726f5
-./node_modules/fsevents/package.json 33d81e8f29917d00789c087012ff0dd5c41249a7
-./node_modules/fsevents/README.md 2e8c7ea5eedc5b6d0aad68c455c2bc7714ae3082
@@ -52191,14 +52186,0 @@
-./node_modules/glob-watcher/node_modules/fsevents/.travis.yml c99575ca53d984208751dbb0b67bdba678ee2ac0
-./node_modules/glob-watcher/node_modules/fsevents/binding.gyp 9e390a6c313ee5310aad5d02dcde695f7cefe0e1
-./node_modules/glob-watcher/node_modules/fsevents/fsevents.cc 1754d04455f127d097e7873faaccb31ea19ed38d
-./node_modules/glob-watcher/node_modules/fsevents/fsevents.js a22ef9f7e08e2a11504baeeb5fdcefe2504c2244
-./node_modules/glob-watcher/node_modules/fsevents/install.js 087bf4d5252f4efe63ec1eecaa06be47ec58f75d
-./node_modules/glob-watcher/node_modules/fsevents/ISSUE_TEMPLATE.md 2c25657a8b4f5610f3b98a590a0c6f69865fe14b
-./node_modules/glob-watcher/node_modules/fsevents/LICENSE aff99c3b222af6dc2cc4d713ee6f46de6febcb4e
-./node_modules/glob-watcher/node_modules/fsevents/package.json 07869328b2e2a76809df642489e76ddf7784bbe8
-./node_modules/glob-watcher/node_modules/fsevents/Readme.md 58a6326efbb8b6403f97e535abff0c305d8a2bbb
-./node_modules/glob-watcher/node_modules/fsevents/src/async.cc 757d44714e7e96d7285e0772a27033a6f52a5b1f
-./node_modules/glob-watcher/node_modules/fsevents/src/constants.cc bfcff93da35ae8c64268dabab1025efe85f7f723
-./node_modules/glob-watcher/node_modules/fsevents/src/methods.cc 864f9ea3a2972721de182fbff624b4cb678724a7
-./node_modules/glob-watcher/node_modules/fsevents/src/storage.cc b12de056e310d86f344274d29fe180c0a7b24057
-./node_modules/glob-watcher/node_modules/fsevents/src/thread.cc 97ebde5f1be23176c5ab77eebd59a1cd239b7d8e
@@ -56874,46 +56855,0 @@
-./node_modules/nan/CHANGELOG.md ecd2085657b6c5602c8c3dd91d57eb7c8b5ce1ae
-./node_modules/nan/doc/asyncworker.md 468f4cd88363adbfeae8566541aeb50cdcb812bc
-./node_modules/nan/doc/buffers.md 379d606e2e03de0cbe5ca3f28d6267b59da7986e
-./node_modules/nan/doc/callback.md c621094ec117a6230eca1a1035217cbf147a4c28
-./node_modules/nan/doc/converters.md 87a44ab8436a0a2c5ca5878fb0e3b40d067c3d9c
-./node_modules/nan/doc/errors.md 82139e268ca9eeff13c18e21cb1b96a723387d83
-./node_modules/nan/doc/json.md 21d5a8331fa417ce770bf579b9a1986fc443120a
-./node_modules/nan/doc/maybe_types.md 926829bc63537017e8fcd921bd4a2716e03436f5
-./node_modules/nan/doc/methods.md 2e7362aeb4754765955d9429210fb209d7dccb91
-./node_modules/nan/doc/new.md 73eb21128867e7ab3113adc211d2862bb6568b50
-./node_modules/nan/doc/node_misc.md 07d7e9b2d0353de05e14b04247b3c71644636292
-./node_modules/nan/doc/object_wrappers.md f1d7969133fe68035faef7e2ab72e9ca2d91a105
-./node_modules/nan/doc/persistent.md 35fba177c2d19f231dc1602a7b3cd6b3c610b25b
-./node_modules/nan/doc/scopes.md d9344a3b89e5ebf88f074a41d1eb301cf4eaf313
-./node_modules/nan/doc/script.md 401e146681be84ce4b107750ac5f72d14b46450c
-./node_modules/nan/doc/string_bytes.md f2d9b8259c38fc4fe88f1f1324273481ac0d328e
-./node_modules/nan/doc/v8_internals.md 2621f7bc7c1e83f966a58fd068d14704785f47c6
-./node_modules/nan/doc/v8_misc.md 49c3d1e9164d062c14485fb96a7e6f19c21b0d57
-./node_modules/nan/include_dirs.js cd38e47a4ea58e4b7b31355a1af480ccd04b568f
-./node_modules/nan/LICENSE.md 66f29a05dcb080ea671bbb6a7046e2fccfdd468c
-./node_modules/nan/nan_callbacks_12_inl.h 5b27fa1ff1c4e97056d58a64205db5ee40d688a0
-./node_modules/nan/nan_callbacks_pre_12_inl.h 4b3855c7321bc41196fcf21813b7d6dac83d34ee
-./node_modules/nan/nan_callbacks.h 3d438ff892fb34c6755e0751f94d232f9ff24cbb
-./node_modules/nan/nan_converters_43_inl.h 2ffd6ae286d2d7147d5bba3d4eaebe118ccf1b47
-./node_modules/nan/nan_converters_pre_43_inl.h edc38da56abd775e7c5ff653cfaef5601ff8aeee
-./node_modules/nan/nan_converters.h 650692d465767658e2859566aa7775f086d6c003
-./node_modules/nan/nan_define_own_property_helper.h b23055a2f3fc0360b80356913445566f4c933933
-./node_modules/nan/nan_implementation_12_inl.h 863a8924c6f8bc669a5e40bd382ec2e0368e3283
-./node_modules/nan/nan_implementation_pre_12_inl.h 4a3d8fbc7032e8a66bfbdb6dc1a741a8c194d6a5
-./node_modules/nan/nan_json.h a0b2c447d1195f9abfdea2aef5a4291ffcfd8be1
-./node_modules/nan/nan_maybe_43_inl.h 883baa0191b3b544a3cb17e48579b63d72796f9f
-./node_modules/nan/nan_maybe_pre_43_inl.h 9d9e75a4a0be0d38bffda0959796eb61750b7b66
-./node_modules/nan/nan_new.h 87c7614eea3bff7c2a1c3fbd316897e6a9b01576
-./node_modules/nan/nan_object_wrap.h 2ba8a7606dd4a2a41170c953613e82415b744a49
-./node_modules/nan/nan_persistent_12_inl.h 9b468716c6c928237fca681b6bf914a4496b96a6
-./node_modules/nan/nan_persistent_pre_12_inl.h 788187155cd3404bb9845e8db96d6c0a6edc6dac
-./node_modules/nan/nan_private.h 680d5adaf4f5356f2f9946ccd796859c9c2b7831
-./node_modules/nan/nan_string_bytes.h bdf8bfb9e779171768a04ec6e9d1e074c10874e1
-./node_modules/nan/nan_typedarray_contents.h b1c080c9a88833e7bee3a33e647d9f0d490ade94
-./node_modules/nan/nan_weak.h 784e34afe6ef00762acf3ec17b100b13734cf70a
-./node_modules/nan/nan.h 1fec565a5c53d69adf984f3488a97f067e59c161
-./node_modules/nan/package.json 0febad4d13b75ad9b624b29fc72803096d1c7ee6
-./node_modules/nan/README.md 10516603b429a3b87ad3644d09536d43b9448aee
-./node_modules/nan/tools/1to2.js 56909b83fb277ac1b88881df62310e71c8a9b38b
-./node_modules/nan/tools/package.json c8b6de0212f33be85f01aea1581791bd14aa2a73
-./node_modules/nan/tools/README.md a5103d8b2150ba5fd2736fbb6fd2a2a819596244
@@ -66604 +66540 @@
-./remote/node_modules/.package-lock.json f32b287198fd440aade0aa349f35ebcc8217afe4
+./remote/node_modules/.package-lock.json ca2d3cf62de31af850f94f469a258958e1d936ea
@@ -67065,4 +67001,8 @@
-./remote/node_modules/@parcel/watcher-darwin-arm64/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
-./remote/node_modules/@parcel/watcher-darwin-arm64/package.json cde6c26285658b89ce3b44079899ef6de6220c94
-./remote/node_modules/@parcel/watcher-darwin-arm64/README.md 67db4e325f863885308ea13165ec7147af246365
-./remote/node_modules/@parcel/watcher-darwin-arm64/watcher.node 05ac5feed6b995165ecca4ed441f70e01d66d867
+./remote/node_modules/@parcel/watcher-linux-x64-glibc/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
+./remote/node_modules/@parcel/watcher-linux-x64-glibc/package.json b68af5af73abe94ce13b7eac62fbd33fde9c93a3
+./remote/node_modules/@parcel/watcher-linux-x64-glibc/README.md 436c3282e6d9276479690c63c01cdac8a947f252
+./remote/node_modules/@parcel/watcher-linux-x64-glibc/watcher.node a92e6357173cf8e03c7741d68caed3c8cf9bed5e
+./remote/node_modules/@parcel/watcher-linux-x64-musl/LICENSE 5d5650489e5a7b1ae0bf7240198bf655c425ea7c
+./remote/node_modules/@parcel/watcher-linux-x64-musl/package.json 18cc5406b48d8aa981a6cd01f0bffa4708925eb3
+./remote/node_modules/@parcel/watcher-linux-x64-musl/README.md 1a555fbeb766e8635f80dc598b91548efbf2cf52
+./remote/node_modules/@parcel/watcher-linux-x64-musl/watcher.node 334819f92958ed79457a3d1eb9b2b0bd414ccdd5
@@ -70438 +70378 @@
-./test/automation/node_modules/.package-lock.json fc34007bd93f88b3db0bf6ccf2cafafbecaf54de
+./test/automation/node_modules/.package-lock.json 3c95d1fa783bd7d8874acd8b09543d01fce0f991
@@ -71654,6 +71593,0 @@
-./test/automation/node_modules/fsevents/fsevents.d.ts 4a34485f4674a0532f43fcd742419d73ee5edf9f
-./test/automation/node_modules/fsevents/fsevents.js 3e88cf9aaf616d665648c8f0de0202615227b0c7
-./test/automation/node_modules/fsevents/fsevents.node e73e5bf267a38e2f1d4276bd71ccb06e58e62c1c
-./test/automation/node_modules/fsevents/LICENSE ec92320664e24cfb1fd63498769b127ce64726f5
-./test/automation/node_modules/fsevents/package.json 583a70fa68dce7a6848a1c9c13a4898db877a4cf
-./test/automation/node_modules/fsevents/README.md 2ed45bdd2bce0c7a32672a3655636ce82cdccb8a
diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index cd5b77d07206..f947a7fcd0c1 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -57 +57 @@ stdenv.mkDerivation (finalAttrs: {
-        outputHash = "sha256-nNr5vizZ8UwE0B08hDvLBLZYAfCA/5eSTOrqunfA574=";
+        outputHash = "sha256-tb8f8l+vRsRw3yfoeLilPRJWBGqms8LsmNPBjJdqEEU=";
```
