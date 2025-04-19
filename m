From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove usage of deprecated apple_sdk frameworks
Date: Sat, 19 Apr 2025 03:39:52 +0000
Message-ID: <398707.c2816501001@nixpkgs.nixlore.dev>
In-Reply-To: <398707@nixpkgs.nixlore.dev>
References: <398707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398707#issuecomment-2816501001
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ diff -u <(sort old/paths | tr -s '[:space:]') <(sort new/paths | tr -s '[:space:]')
```
```diff
--- /dev/fd/11	2025-04-18 23:39:24
+++ /dev/fd/12	2025-04-18 23:39:24
@@ -28153,31 +28153,26 @@
 lixPackageSets.latest.editline.aarch64-linux dev=/nix/store/f15bzv82xxnd2jgffpqg07dsm7mvbs28-editline-1.17.1-dev;doc=/nix/store/gbnjddbwj02zzw3kpap5ixm92q2fqfp0-editline-1.17.1-doc;man=/nix/store/vs25y9v2k7s2avz1swd58s39xx2avz8z-editline-1.17.1-man;/nix/store/abi72kc7fcrk5xw02z9s16p0qz7kldlm-editline-1.17.1
 lixPackageSets.latest.lix.aarch64-linux debug=/nix/store/8r1d5ch9rh45fz4rb9argfdfbc57ch7k-lix-2.92.0-debug;dev=/nix/store/x7xp3krxyxjwsjxhmadv1cax2srqa9q3-lix-2.92.0-dev;devdoc=/nix/store/zbybmqdajw8xgyy6s022q51iaxlmzpq2-lix-2.92.0-devdoc;doc=/nix/store/bai14rk7gi8jz0wznby6r9dr5sg6f2f5-lix-2.92.0-doc;man=/nix/store/cg1ngvfiphkz254n5h329x4v86kf59hb-lix-2.92.0-man;/nix/store/01b4mlg06qn1fr12nwk8gmxprpm9m7ql-lix-2.92.0
 lixPackageSets.latest.nix-eval-jobs.aarch64-linux /nix/store/4z21ih5hf6jjnr5qzm2d855f6ys1n5rp-nix-eval-jobs-2.92.0
-lixPackageSets.latest.Security.aarch64-linux /nix/store/nc1s0l3ssnwydz50ww04r2kn05jfcw0b-Security-11.0
 lixPackageSets.lix_2_90.aws-sdk-cpp.aarch64-linux dev=/nix/store/4ljk3icv8316kxs3dwahka49fc3hiv14-aws-sdk-cpp-1.11.448-dev;/nix/store/k18q5ycvk2jlmk4zwrsil41bvvamg0h0-aws-sdk-cpp-1.11.448
 lixPackageSets.lix_2_90.boehmgc.aarch64-linux debug=/nix/store/q2b1b2ywny3sxdafvih5ccralqifslx2-boehm-gc-8.2.8-debug;dev=/nix/store/kz5h9s4d1q8v84fiyw3yc8d8w3bjja0w-boehm-gc-8.2.8-dev;doc=/nix/store/mv92ivk46kl4ij358wzxf1njkycw2fw8-boehm-gc-8.2.8-doc;/nix/store/dhw4glc4q9g5dq6cl0nswk45a9slhflx-boehm-gc-8.2.8
 lixPackageSets.lix_2_90.editline.aarch64-linux dev=/nix/store/f15bzv82xxnd2jgffpqg07dsm7mvbs28-editline-1.17.1-dev;doc=/nix/store/gbnjddbwj02zzw3kpap5ixm92q2fqfp0-editline-1.17.1-doc;man=/nix/store/vs25y9v2k7s2avz1swd58s39xx2avz8z-editline-1.17.1-man;/nix/store/abi72kc7fcrk5xw02z9s16p0qz7kldlm-editline-1.17.1
 lixPackageSets.lix_2_90.lix.aarch64-linux debug=/nix/store/f12g405w0fkq7vqw7wwdmgj0wchzdna7-lix-2.90.0-debug;dev=/nix/store/8rckz84gbn5l8zrljya6c5qbw64wl8zx-lix-2.90.0-dev;devdoc=/nix/store/490ldm1cp3r36a92cc5qq2mrsjwl9mi4-lix-2.90.0-devdoc;doc=/nix/store/cqd0ml1r0gqbx7zhfn75bkw0j9wy48c4-lix-2.90.0-doc;man=/nix/store/z2x01pbj6fgj939jzgzsr1w8pnlm13iz-lix-2.90.0-man;/nix/store/vm2s4mx7h36rkv2wl1jnm7q7di7kqmny-lix-2.90.0
 lixPackageSets.lix_2_90.nix-eval-jobs.aarch64-linux /nix/store/2fc4x8vbjhxkgkzhmdazw9l0d2h5jlpq-nix-eval-jobs-2.90.0
-lixPackageSets.lix_2_90.Security.aarch64-linux /nix/store/nc1s0l3ssnwydz50ww04r2kn05jfcw0b-Security-11.0
 lixPackageSets.lix_2_91.aws-sdk-cpp.aarch64-linux dev=/nix/store/4ljk3icv8316kxs3dwahka49fc3hiv14-aws-sdk-cpp-1.11.448-dev;/nix/store/k18q5ycvk2jlmk4zwrsil41bvvamg0h0-aws-sdk-cpp-1.11.448
 lixPackageSets.lix_2_91.boehmgc.aarch64-linux debug=/nix/store/7ahjv6a0j0a4jxdpa6y9cal4zvx3dcpb-boehm-gc-8.2.8-debug;dev=/nix/store/wywzhxks1187vwx5z5zayhs3k0iwkns5-boehm-gc-8.2.8-dev;doc=/nix/store/wyl40n01cialzhqrbqvg6nbjzp21wdyb-boehm-gc-8.2.8-doc;/nix/store/mnyf7iwcj3wz7vi03vlr9azkf30pcd1l-boehm-gc-8.2.8
 lixPackageSets.lix_2_91.editline.aarch64-linux dev=/nix/store/f15bzv82xxnd2jgffpqg07dsm7mvbs28-editline-1.17.1-dev;doc=/nix/store/gbnjddbwj02zzw3kpap5ixm92q2fqfp0-editline-1.17.1-doc;man=/nix/store/vs25y9v2k7s2avz1swd58s39xx2avz8z-editline-1.17.1-man;/nix/store/abi72kc7fcrk5xw02z9s16p0qz7kldlm-editline-1.17.1
 lixPackageSets.lix_2_91.lix.aarch64-linux debug=/nix/store/7ydmamrxrm2mlmwrwar8v4dxjjqjvd6h-lix-2.91.1-debug;dev=/nix/store/ll23j2aw1q8bj81x4bs8029xckw9cwcm-lix-2.91.1-dev;devdoc=/nix/store/p0m1a1g8q96jlj17yh8cwbr0x3q2g2yw-lix-2.91.1-devdoc;doc=/nix/store/bgjfbhq9i11jxck1kplphwl8zlgf7sfy-lix-2.91.1-doc;man=/nix/store/jv95cagxgvz6p4d35rpxbjqxd3nms0vz-lix-2.91.1-man;/nix/store/d4qny8mzqzy81v99hf2mpqkkj386akr0-lix-2.91.1
 lixPackageSets.lix_2_91.nix-eval-jobs.aarch64-linux /nix/store/zlhfh44y90161afk47fbah6pdnf5bmzr-nix-eval-jobs-2.91.0
-lixPackageSets.lix_2_91.Security.aarch64-linux /nix/store/nc1s0l3ssnwydz50ww04r2kn05jfcw0b-Security-11.0
 lixPackageSets.lix_2_92.aws-sdk-cpp.aarch64-linux dev=/nix/store/4ljk3icv8316kxs3dwahka49fc3hiv14-aws-sdk-cpp-1.11.448-dev;/nix/store/k18q5ycvk2jlmk4zwrsil41bvvamg0h0-aws-sdk-cpp-1.11.448
 lixPackageSets.lix_2_92.boehmgc.aarch64-linux debug=/nix/store/7ahjv6a0j0a4jxdpa6y9cal4zvx3dcpb-boehm-gc-8.2.8-debug;dev=/nix/store/wywzhxks1187vwx5z5zayhs3k0iwkns5-boehm-gc-8.2.8-dev;doc=/nix/store/wyl40n01cialzhqrbqvg6nbjzp21wdyb-boehm-gc-8.2.8-doc;/nix/store/mnyf7iwcj3wz7vi03vlr9azkf30pcd1l-boehm-gc-8.2.8
 lixPackageSets.lix_2_92.editline.aarch64-linux dev=/nix/store/f15bzv82xxnd2jgffpqg07dsm7mvbs28-editline-1.17.1-dev;doc=/nix/store/gbnjddbwj02zzw3kpap5ixm92q2fqfp0-editline-1.17.1-doc;man=/nix/store/vs25y9v2k7s2avz1swd58s39xx2avz8z-editline-1.17.1-man;/nix/store/abi72kc7fcrk5xw02z9s16p0qz7kldlm-editline-1.17.1
 lixPackageSets.lix_2_92.lix.aarch64-linux debug=/nix/store/8r1d5ch9rh45fz4rb9argfdfbc57ch7k-lix-2.92.0-debug;dev=/nix/store/x7xp3krxyxjwsjxhmadv1cax2srqa9q3-lix-2.92.0-dev;devdoc=/nix/store/zbybmqdajw8xgyy6s022q51iaxlmzpq2-lix-2.92.0-devdoc;doc=/nix/store/bai14rk7gi8jz0wznby6r9dr5sg6f2f5-lix-2.92.0-doc;man=/nix/store/cg1ngvfiphkz254n5h329x4v86kf59hb-lix-2.92.0-man;/nix/store/01b4mlg06qn1fr12nwk8gmxprpm9m7ql-lix-2.92.0
 lixPackageSets.lix_2_92.nix-eval-jobs.aarch64-linux /nix/store/4z21ih5hf6jjnr5qzm2d855f6ys1n5rp-nix-eval-jobs-2.92.0
-lixPackageSets.lix_2_92.Security.aarch64-linux /nix/store/nc1s0l3ssnwydz50ww04r2kn05jfcw0b-Security-11.0
 lixPackageSets.stable.aws-sdk-cpp.aarch64-linux dev=/nix/store/4ljk3icv8316kxs3dwahka49fc3hiv14-aws-sdk-cpp-1.11.448-dev;/nix/store/k18q5ycvk2jlmk4zwrsil41bvvamg0h0-aws-sdk-cpp-1.11.448
 lixPackageSets.stable.boehmgc.aarch64-linux debug=/nix/store/7ahjv6a0j0a4jxdpa6y9cal4zvx3dcpb-boehm-gc-8.2.8-debug;dev=/nix/store/wywzhxks1187vwx5z5zayhs3k0iwkns5-boehm-gc-8.2.8-dev;doc=/nix/store/wyl40n01cialzhqrbqvg6nbjzp21wdyb-boehm-gc-8.2.8-doc;/nix/store/mnyf7iwcj3wz7vi03vlr9azkf30pcd1l-boehm-gc-8.2.8
 lixPackageSets.stable.editline.aarch64-linux dev=/nix/store/f15bzv82xxnd2jgffpqg07dsm7mvbs28-editline-1.17.1-dev;doc=/nix/store/gbnjddbwj02zzw3kpap5ixm92q2fqfp0-editline-1.17.1-doc;man=/nix/store/vs25y9v2k7s2avz1swd58s39xx2avz8z-editline-1.17.1-man;/nix/store/abi72kc7fcrk5xw02z9s16p0qz7kldlm-editline-1.17.1
 lixPackageSets.stable.lix.aarch64-linux debug=/nix/store/7ydmamrxrm2mlmwrwar8v4dxjjqjvd6h-lix-2.91.1-debug;dev=/nix/store/ll23j2aw1q8bj81x4bs8029xckw9cwcm-lix-2.91.1-dev;devdoc=/nix/store/p0m1a1g8q96jlj17yh8cwbr0x3q2g2yw-lix-2.91.1-devdoc;doc=/nix/store/bgjfbhq9i11jxck1kplphwl8zlgf7sfy-lix-2.91.1-doc;man=/nix/store/jv95cagxgvz6p4d35rpxbjqxd3nms0vz-lix-2.91.1-man;/nix/store/d4qny8mzqzy81v99hf2mpqkkj386akr0-lix-2.91.1
 lixPackageSets.stable.nix-eval-jobs.aarch64-linux /nix/store/zlhfh44y90161afk47fbah6pdnf5bmzr-nix-eval-jobs-2.91.0
-lixPackageSets.stable.Security.aarch64-linux /nix/store/nc1s0l3ssnwydz50ww04r2kn05jfcw0b-Security-11.0
 lixStatic.aarch64-linux dev=/nix/store/j59lcmkjxrqxzhli4q20hmbqfzghd0b1-lix-static-aarch64-unknown-linux-musl-2.91.1-dev;/nix/store/f361qszhs0v7adcqz8srzamcpqzqh27r-lix-static-aarch64-unknown-linux-musl-2.91.1
 lizardfs.aarch64-linux /nix/store/rl131x1rx5582pn6gifbkcng3wcsb4ll-lizardfs-3.13.0-rc3
 lk-jwt-service.aarch64-linux /nix/store/5cql7s8y498gz4zj0zig0cj8cp65k5i9-lk-jwt-service-0.2.3
@@ -32025,7 +32020,7 @@
 nixpkgs-hammering.aarch64-linux /nix/store/y0lin88a3ppg5azg4s8qh67zfal47hzc-nixpkgs-hammering-0-unstable-2025-02-09
 nixpkgs-lint-community.aarch64-linux /nix/store/j042qfh1ndwhc4rr5ay4czg4akp80bav-nixpkgs-lint-0.3.0
 nixpkgs-lint.aarch64-linux /nix/store/caddlywr16yldfh7sqj5ds0xjvf6b2sd-nixpkgs-lint-1
-nixpkgs-manual.aarch64-linux /nix/store/kdihmlzn20pzz0ff5lrl1xzpqv971jzk-nixpkgs-manual
+nixpkgs-manual.aarch64-linux /nix/store/bcavhgzkxh6x7a3f8p1vs2ljhsmnv3z4-nixpkgs-manual
 nixpkgs-openjdk-updater.aarch64-linux dist=/nix/store/vc2nlw4mpksi4yph5hf0dv6q0v2j2iqh-nixpkgs-openjdk-updater-0.1.0-dist;/nix/store/sixx2fiaara4zw009i6jz0rjyak20nl7-nixpkgs-openjdk-updater-0.1.0
 nixpkgs-pytools.aarch64-linux dist=/nix/store/1hd37wzwplp5jrj1wy0wl7bmf1d3hf1x-python3.12-nixpkgs-pytools-1.3.0-dist;/nix/store/sbhwylvb8l03v5c5kzcxw1daij1fibis-python3.12-nixpkgs-pytools-1.3.0
 nixpkgs-review.aarch64-linux dist=/nix/store/s1d3rz9vp414lhhh17zrsg2ahfrk36yh-nixpkgs-review-3.2.0-dist;/nix/store/3jd5phc3i39w40wjf6ab0n8fih63xihw-nixpkgs-review-3.2.0
@@ -59047,7 +59042,7 @@
 reiserfsprogs.aarch64-linux /nix/store/kggjiwbymxsqpjssad5v6i0vdvanl8br-reiserfsprogs-3.6.27
 rekor-cli.aarch64-linux /nix/store/p6ladsai5973gbp35wbb83vqp1mv6fmy-rekor-cli-1.3.10
 rekor-server.aarch64-linux /nix/store/b1ad4hsyanxfkzcmz8rnxs5m3b1k5gv6-rekor-server-1.3.10
-release-checks /nix/store/cn8bj3jjdpd7rc09avsfzldp8dzhxgja-nixpkgs-release-checks
+release-checks /nix/store/bh2wixx86rrbqbrqw3wmmz0i39fjmxrm-nixpkgs-release-checks
 release-plz.aarch64-linux /nix/store/d7ibwazcbgz1nwc8ia6hr7nbrzf28rdi-release-plz-0.3.132
 relic.aarch64-linux /nix/store/8d8h636yq0b20m59387zdf7ahq3ij5l6-relic-8.2.0
 remake.aarch64-linux /nix/store/9ykc1pd94xwgfvvbxzs8yjm75ni81qkr-remake-4.3+dbg-1.6
```
