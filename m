From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vengi-tools: 0.0.32 -> 0.0.33
Date: Tue, 20 Aug 2024 23:35:42 +0000
Message-ID: <333010.c2299930937@nixpkgs.nixlore.dev>
In-Reply-To: <333010@nixpkgs.nixlore.dev>
References: <333010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333010#issuecomment-2299930937
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333010` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vengi-tools

Log:
```
$ nix build --file /nix/store/1vfkyqzgb4i3m4axzzg74353zxp7zd9r-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/smancill/.cache/nixpkgs-review/pr-333010/nixpkgs nixpkgs-overlays=/var/folders/kk/59b8hjx139qb_kk7fbhw9b_w0000gn/T/tmpedyybjd2' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr system x86_64-darwin --argstr nixpkgs-path /Users/smancill/.cache/nixpkgs-review/pr-333010/nixpkgs --argstr nixpkgs-config-path /var/folders/kk/59b8hjx139qb_kk7fbhw9b_w0000gn/T/tmpgzi9kejj.nix --argstr attrs-path /Users/smancill/.cache/nixpkgs-review/pr-333010/attrs.nix --log-format bar-with-logs --max-jobs 1
source> install: skipping file '/dev/fd/63', as it was replaced while being copied
source> trying https://github.com/mgerhardy/vengi/archive/v0.0.33.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 34.8M    0 34.8M    0     0  9201k      0 --:--:--  0:00:03 --:--:-- 12.0M
source> unpacking source archive /private/tmp/nix-build-source.drv-0/v0.0.33.tar.gz
vengi-tools> _addToLuaPath called for dir /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6
vengi-tools> _addToLuaPath called for dir /nix/store/j6m8g36w0im5jbzi506lfyr739xl9pc3-pkg-config-wrapper-0.29.2
vengi-tools> _addToLuaPath called for dir /nix/store/xr9gr2k9wsmpgwgydxjnajgyf9dqy5p9-ninja-1.12.1
vengi-tools> _addToLuaPath called for dir /nix/store/dc7kp6g4s76jlfjhjdpibjfc8pglhlcs-python3-3.12.4
vengi-tools> _addToLuaPath called for dir /nix/store/5z9am2zxz4pkvd4w1dv053gk2kd87wsa-make-shell-wrapper-hook
vengi-tools> newpath: /nix/store/shifn7yw3mk9dkjqg8d3b0y54ffb9pbz-die-hook
vengi-tools> _addToLuaPath called for dir /nix/store/shifn7yw3mk9dkjqg8d3b0y54ffb9pbz-die-hook
vengi-tools> _addToLuaPath called for dir /nix/store/shifn7yw3mk9dkjqg8d3b0y54ffb9pbz-die-hook
vengi-tools> /nix/store/shifn7yw3mk9dkjqg8d3b0y54ffb9pbz-die-hook already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/7xfaxcyzfnqy61lcnb3ggsav171cbp98-sdkroot-10.12.4
vengi-tools> _addToLuaPath called for dir /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
vengi-tools> _addToLuaPath called for dir /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
vengi-tools> _addToLuaPath called for dir /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
vengi-tools> _addToLuaPath called for dir /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
vengi-tools> _addToLuaPath called for dir /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
vengi-tools> _addToLuaPath called for dir /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
vengi-tools> _addToLuaPath called for dir /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
vengi-tools> _addToLuaPath called for dir /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
vengi-tools> _addToLuaPath called for dir /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
vengi-tools> _addToLuaPath called for dir /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
vengi-tools> _addToLuaPath called for dir /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
vengi-tools> _addToLuaPath called for dir /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
vengi-tools> _addToLuaPath called for dir /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
vengi-tools> _addToLuaPath called for dir /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6
vengi-tools> newpath: /nix/store/zq47jmz0ymngphcwwqzmg2is3q9lrfki-cctools-binutils-darwin-wrapper-1010.6
vengi-tools> _addToLuaPath called for dir /nix/store/zq47jmz0ymngphcwwqzmg2is3q9lrfki-cctools-binutils-darwin-wrapper-1010.6
vengi-tools> _addToLuaPath called for dir /nix/store/zq47jmz0ymngphcwwqzmg2is3q9lrfki-cctools-binutils-darwin-wrapper-1010.6
vengi-tools> /nix/store/zq47jmz0ymngphcwwqzmg2is3q9lrfki-cctools-binutils-darwin-wrapper-1010.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/p89f52rwjz8h9ik440z25nhwj67210jq-libcxx-16.0.6-dev
vengi-tools> newpath: /nix/store/w5g9607qrgwd43v7arg9wb41p1knj4pv-libcxx-16.0.6
vengi-tools> _addToLuaPath called for dir /nix/store/w5g9607qrgwd43v7arg9wb41p1knj4pv-libcxx-16.0.6
vengi-tools> _addToLuaPath called for dir /nix/store/w5g9607qrgwd43v7arg9wb41p1knj4pv-libcxx-16.0.6
vengi-tools> /nix/store/w5g9607qrgwd43v7arg9wb41p1knj4pv-libcxx-16.0.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9iqck1qiajvi3zqgda2mzl59x9asq5ri-compiler-rt-libc-16.0.6-dev
vengi-tools> newpath: /nix/store/k7y46drmlwa84b5y41psa6z26vr9iv5b-compiler-rt-libc-16.0.6
vengi-tools> _addToLuaPath called for dir /nix/store/k7y46drmlwa84b5y41psa6z26vr9iv5b-compiler-rt-libc-16.0.6
vengi-tools> _addToLuaPath called for dir /nix/store/k7y46drmlwa84b5y41psa6z26vr9iv5b-compiler-rt-libc-16.0.6
vengi-tools> /nix/store/k7y46drmlwa84b5y41psa6z26vr9iv5b-compiler-rt-libc-16.0.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/wjcdw95wk62gda5b5y3zvw11plrrg236-binutils-2.42-dev
vengi-tools> newpath: /nix/store/3ks3lj5rkr96726z9j9v4wp9jr4ikl7w-binutils-2.42-lib
vengi-tools> _addToLuaPath called for dir /nix/store/3ks3lj5rkr96726z9j9v4wp9jr4ikl7w-binutils-2.42-lib
vengi-tools> newpath: /nix/store/avx55l178xz7b33rbam6mcmbfd53p1l3-binutils-2.42
vengi-tools> _addToLuaPath called for dir /nix/store/avx55l178xz7b33rbam6mcmbfd53p1l3-binutils-2.42
vengi-tools> _addToLuaPath called for dir /nix/store/3ks3lj5rkr96726z9j9v4wp9jr4ikl7w-binutils-2.42-lib
vengi-tools> /nix/store/3ks3lj5rkr96726z9j9v4wp9jr4ikl7w-binutils-2.42-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/avx55l178xz7b33rbam6mcmbfd53p1l3-binutils-2.42
vengi-tools> /nix/store/avx55l178xz7b33rbam6mcmbfd53p1l3-binutils-2.42 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9npgzkrm4xbls6n73dc2rwpw3wxy4gfw-libdwarf-0.9.2-dev
vengi-tools> newpath: /nix/store/i4wnvkkghnfjhqb6glkds3ivzh0wyrs0-libdwarf-0.9.2-bin
vengi-tools> _addToLuaPath called for dir /nix/store/i4wnvkkghnfjhqb6glkds3ivzh0wyrs0-libdwarf-0.9.2-bin
vengi-tools> newpath: /nix/store/bjs188fz7992bh7wg19qgv28n6fmd7j4-libdwarf-0.9.2-lib
vengi-tools> _addToLuaPath called for dir /nix/store/bjs188fz7992bh7wg19qgv28n6fmd7j4-libdwarf-0.9.2-lib
vengi-tools> _addToLuaPath called for dir /nix/store/i4wnvkkghnfjhqb6glkds3ivzh0wyrs0-libdwarf-0.9.2-bin
vengi-tools> /nix/store/i4wnvkkghnfjhqb6glkds3ivzh0wyrs0-libdwarf-0.9.2-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/bjs188fz7992bh7wg19qgv28n6fmd7j4-libdwarf-0.9.2-lib
vengi-tools> /nix/store/bjs188fz7992bh7wg19qgv28n6fmd7j4-libdwarf-0.9.2-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/m6r07vp9fj58y6f8zly9bhq4xjxp4dkj-backward-1.6
vengi-tools> _addToLuaPath called for dir /nix/store/3vbnp9yw7v9gpd43m5saclyzchrb5w2k-curl-8.9.0-dev
vengi-tools> newpath: /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev
vengi-tools> _addToLuaPath called for dir /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev
vengi-tools> newpath: /nix/store/207rn8bbg05mcr37fpwdlmwlpq2m0q20-brotli-1.1.0-lib
vengi-tools> _addToLuaPath called for dir /nix/store/207rn8bbg05mcr37fpwdlmwlpq2m0q20-brotli-1.1.0-lib
vengi-tools> newpath: /nix/store/klmg946zgmbarjg3hxmv91bnc7sdazjg-brotli-1.1.0
vengi-tools> _addToLuaPath called for dir /nix/store/klmg946zgmbarjg3hxmv91bnc7sdazjg-brotli-1.1.0
vengi-tools> newpath: /nix/store/066lp11lnpwfb3x4spbf7p1plsm5d30a-libkrb5-1.21.3-dev
vengi-tools> _addToLuaPath called for dir /nix/store/066lp11lnpwfb3x4spbf7p1plsm5d30a-libkrb5-1.21.3-dev
vengi-tools> newpath: /nix/store/r5k5iypa1rrq98bsj6xk9y3j4ym4y9ga-apple-lib-xpc
vengi-tools> _addToLuaPath called for dir /nix/store/r5k5iypa1rrq98bsj6xk9y3j4ym4y9ga-apple-lib-xpc
vengi-tools> newpath: /nix/store/688hcxpf6mb7aiwk91mincwvvv0mbi50-apple-framework-Kerberos
vengi-tools> _addToLuaPath called for dir /nix/store/688hcxpf6mb7aiwk91mincwvvv0mbi50-apple-framework-Kerberos
vengi-tools> newpath: /nix/store/364ag7brv8w4h347a3dh70bm5jhnwda7-libkrb5-1.21.3
vengi-tools> _addToLuaPath called for dir /nix/store/364ag7brv8w4h347a3dh70bm5jhnwda7-libkrb5-1.21.3
vengi-tools> newpath: /nix/store/ppq953ymqid141a697d9d26ai0411n7z-nghttp2-1.62.1-dev
vengi-tools> _addToLuaPath called for dir /nix/store/ppq953ymqid141a697d9d26ai0411n7z-nghttp2-1.62.1-dev
vengi-tools> newpath: /nix/store/i25lx6vyk8khpxh4zq68hs37jmxpghpg-nghttp2-1.62.1-lib
vengi-tools> _addToLuaPath called for dir /nix/store/i25lx6vyk8khpxh4zq68hs37jmxpghpg-nghttp2-1.62.1-lib
vengi-tools> newpath: /nix/store/zhx6v50szv3lmn7b9hn8awhyw4nxrfmk-nghttp2-1.62.1
vengi-tools> _addToLuaPath called for dir /nix/store/zhx6v50szv3lmn7b9hn8awhyw4nxrfmk-nghttp2-1.62.1
vengi-tools> newpath: /nix/store/r81207w7d8qcznqpw5fdqz0k6q3n9204-libidn2-2.3.7-dev
vengi-tools> _addToLuaPath called for dir /nix/store/r81207w7d8qcznqpw5fdqz0k6q3n9204-libidn2-2.3.7-dev
vengi-tools> newpath: /nix/store/06a91zfm00jsrxaadg0x7hxv6ns0cs4n-libidn2-2.3.7-bin
vengi-tools> _addToLuaPath called for dir /nix/store/06a91zfm00jsrxaadg0x7hxv6ns0cs4n-libidn2-2.3.7-bin
vengi-tools> newpath: /nix/store/mlg784v9gff2fsaz6y7jm0mg0920z495-libidn2-2.3.7
vengi-tools> _addToLuaPath called for dir /nix/store/mlg784v9gff2fsaz6y7jm0mg0920z495-libidn2-2.3.7
vengi-tools> newpath: /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev
vengi-tools> _addToLuaPath called for dir /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev
vengi-tools> newpath: /nix/store/k414q6msrf9hnx69nvl0wz6yjgj7h2yj-openssl-3.0.14-bin
vengi-tools> _addToLuaPath called for dir /nix/store/k414q6msrf9hnx69nvl0wz6yjgj7h2yj-openssl-3.0.14-bin
vengi-tools> newpath: /nix/store/ymhcza3cq2svnn3rm8069xglycfxfaai-openssl-3.0.14
vengi-tools> _addToLuaPath called for dir /nix/store/ymhcza3cq2svnn3rm8069xglycfxfaai-openssl-3.0.14
vengi-tools> newpath: /nix/store/hy5z5glx6y2jj7z8qr4zq4lkggmz210k-libpsl-0.21.5-dev
vengi-tools> _addToLuaPath called for dir /nix/store/hy5z5glx6y2jj7z8qr4zq4lkggmz210k-libpsl-0.21.5-dev
vengi-tools> newpath: /nix/store/fkacg5a0i0rm6303s39rp1bbj78wsm9r-publicsuffix-list-0-unstable-2024-06-19
vengi-tools> _addToLuaPath called for dir /nix/store/fkacg5a0i0rm6303s39rp1bbj78wsm9r-publicsuffix-list-0-unstable-2024-06-19
vengi-tools> newpath: /nix/store/z2h0pig8h21r1drfmsnvn8msmhjjy21w-libpsl-0.21.5-bin
vengi-tools> _addToLuaPath called for dir /nix/store/z2h0pig8h21r1drfmsnvn8msmhjjy21w-libpsl-0.21.5-bin
vengi-tools> newpath: /nix/store/h8h82h997s4z7d9szy4z7kic4vwla191-libpsl-0.21.5
vengi-tools> _addToLuaPath called for dir /nix/store/h8h82h997s4z7d9szy4z7kic4vwla191-libpsl-0.21.5
vengi-tools> newpath: /nix/store/19dy95ccmgdfk634z495v37c3zp5220x-libssh2-1.11.0-dev
vengi-tools> _addToLuaPath called for dir /nix/store/19dy95ccmgdfk634z495v37c3zp5220x-libssh2-1.11.0-dev
vengi-tools> newpath: /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev
vengi-tools> _addToLuaPath called for dir /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev
vengi-tools> /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev already parsed
vengi-tools> newpath: /nix/store/w5d6k4z3b553v0jda5ncw19f7xc2w1rg-libssh2-1.11.0
vengi-tools> _addToLuaPath called for dir /nix/store/w5d6k4z3b553v0jda5ncw19f7xc2w1rg-libssh2-1.11.0
vengi-tools> newpath: /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> _addToLuaPath called for dir /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> newpath: /nix/store/y2asf4aahv0idia8p9wbph4rdd1713c8-zlib-1.3.1
vengi-tools> _addToLuaPath called for dir /nix/store/y2asf4aahv0idia8p9wbph4rdd1713c8-zlib-1.3.1
vengi-tools> newpath: /nix/store/2j8lrskjf61dzxwwjsy5jkhpiixk91g6-zstd-1.5.6-dev
vengi-tools> _addToLuaPath called for dir /nix/store/2j8lrskjf61dzxwwjsy5jkhpiixk91g6-zstd-1.5.6-dev
vengi-tools> newpath: /nix/store/x1gc4kirr9ab7nppincnc82ng72awj74-zstd-1.5.6-bin
vengi-tools> _addToLuaPath called for dir /nix/store/x1gc4kirr9ab7nppincnc82ng72awj74-zstd-1.5.6-bin
vengi-tools> newpath: /nix/store/qabffl2qyph40d9nga29kkkwh1hppp7p-zstd-1.5.6
vengi-tools> _addToLuaPath called for dir /nix/store/qabffl2qyph40d9nga29kkkwh1hppp7p-zstd-1.5.6
vengi-tools> newpath: /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation
vengi-tools> _addToLuaPath called for dir /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation
vengi-tools> newpath: /nix/store/swldkn66f53s3d94d6zxygh7dpkzfvwh-apple-framework-CoreServices
vengi-tools> _addToLuaPath called for dir /nix/store/swldkn66f53s3d94d6zxygh7dpkzfvwh-apple-framework-CoreServices
vengi-tools> newpath: /nix/store/9m716xav6bp2p06pi03i8z7jdjrpgcw4-apple-framework-CFNetwork
vengi-tools> _addToLuaPath called for dir /nix/store/9m716xav6bp2p06pi03i8z7jdjrpgcw4-apple-framework-CFNetwork
vengi-tools> newpath: /nix/store/6zdrfgxllf0gvgawc3ry6pwr2dlrhy6l-apple-framework-CoreAudio
vengi-tools> _addToLuaPath called for dir /nix/store/6zdrfgxllf0gvgawc3ry6pwr2dlrhy6l-apple-framework-CoreAudio
vengi-tools> newpath: /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> _addToLuaPath called for dir /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> newpath: /nix/store/ig38yf6wsqz1hkw8rii60hl41jxwdqpj-apple-framework-CoreData
vengi-tools> _addToLuaPath called for dir /nix/store/ig38yf6wsqz1hkw8rii60hl41jxwdqpj-apple-framework-CoreData
vengi-tools> newpath: /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation
vengi-tools> _addToLuaPath called for dir /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation
vengi-tools> /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation already parsed
vengi-tools> newpath: /nix/store/z1izj831m8fzvisky4dx20lgli7b2nd9-apple-framework-DiskArbitration
vengi-tools> _addToLuaPath called for dir /nix/store/z1izj831m8fzvisky4dx20lgli7b2nd9-apple-framework-DiskArbitration
vengi-tools> newpath: /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> _addToLuaPath called for dir /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit already parsed
vengi-tools> newpath: /nix/store/8450y4x9imha602mbm2l6hg1bgklkngg-apple-framework-NetFS
vengi-tools> _addToLuaPath called for dir /nix/store/8450y4x9imha602mbm2l6hg1bgklkngg-apple-framework-NetFS
vengi-tools> newpath: /nix/store/4zpcwfxvb2lxbilqg7kggkgiydrvqllc-apple-framework-OpenDirectory
vengi-tools> _addToLuaPath called for dir /nix/store/4zpcwfxvb2lxbilqg7kggkgiydrvqllc-apple-framework-OpenDirectory
vengi-tools> newpath: /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> _addToLuaPath called for dir /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> newpath: /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> _addToLuaPath called for dir /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit already parsed
vengi-tools> newpath: /nix/store/sff487221f7yr0k31gf1l49gk4sfj8dc-apple-framework-ServiceManagement
vengi-tools> _addToLuaPath called for dir /nix/store/sff487221f7yr0k31gf1l49gk4sfj8dc-apple-framework-ServiceManagement
vengi-tools> newpath: /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> _addToLuaPath called for dir /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security already parsed
vengi-tools> newpath: /nix/store/9fbi14p050dhlgd0msc43kjy76dgs5x9-apple-framework-SystemConfiguration
vengi-tools> _addToLuaPath called for dir /nix/store/9fbi14p050dhlgd0msc43kjy76dgs5x9-apple-framework-SystemConfiguration
vengi-tools> newpath: /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> _addToLuaPath called for dir /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security already parsed
vengi-tools> newpath: /nix/store/kh8mmpqim42chc9s12h7hk34v5lnws32-curl-8.9.0-bin
vengi-tools> _addToLuaPath called for dir /nix/store/kh8mmpqim42chc9s12h7hk34v5lnws32-curl-8.9.0-bin
vengi-tools> newpath: /nix/store/r5k1h1777nq0l8hhbb5w6nklj1br5yxb-curl-8.9.0
vengi-tools> _addToLuaPath called for dir /nix/store/r5k1h1777nq0l8hhbb5w6nklj1br5yxb-curl-8.9.0
vengi-tools> _addToLuaPath called for dir /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev
vengi-tools> /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/207rn8bbg05mcr37fpwdlmwlpq2m0q20-brotli-1.1.0-lib
vengi-tools> /nix/store/207rn8bbg05mcr37fpwdlmwlpq2m0q20-brotli-1.1.0-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/klmg946zgmbarjg3hxmv91bnc7sdazjg-brotli-1.1.0
vengi-tools> /nix/store/klmg946zgmbarjg3hxmv91bnc7sdazjg-brotli-1.1.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/066lp11lnpwfb3x4spbf7p1plsm5d30a-libkrb5-1.21.3-dev
vengi-tools> /nix/store/066lp11lnpwfb3x4spbf7p1plsm5d30a-libkrb5-1.21.3-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/r5k5iypa1rrq98bsj6xk9y3j4ym4y9ga-apple-lib-xpc
vengi-tools> /nix/store/r5k5iypa1rrq98bsj6xk9y3j4ym4y9ga-apple-lib-xpc already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/688hcxpf6mb7aiwk91mincwvvv0mbi50-apple-framework-Kerberos
vengi-tools> /nix/store/688hcxpf6mb7aiwk91mincwvvv0mbi50-apple-framework-Kerberos already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/364ag7brv8w4h347a3dh70bm5jhnwda7-libkrb5-1.21.3
vengi-tools> /nix/store/364ag7brv8w4h347a3dh70bm5jhnwda7-libkrb5-1.21.3 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ppq953ymqid141a697d9d26ai0411n7z-nghttp2-1.62.1-dev
vengi-tools> /nix/store/ppq953ymqid141a697d9d26ai0411n7z-nghttp2-1.62.1-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/i25lx6vyk8khpxh4zq68hs37jmxpghpg-nghttp2-1.62.1-lib
vengi-tools> /nix/store/i25lx6vyk8khpxh4zq68hs37jmxpghpg-nghttp2-1.62.1-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/zhx6v50szv3lmn7b9hn8awhyw4nxrfmk-nghttp2-1.62.1
vengi-tools> /nix/store/zhx6v50szv3lmn7b9hn8awhyw4nxrfmk-nghttp2-1.62.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/r81207w7d8qcznqpw5fdqz0k6q3n9204-libidn2-2.3.7-dev
vengi-tools> /nix/store/r81207w7d8qcznqpw5fdqz0k6q3n9204-libidn2-2.3.7-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/06a91zfm00jsrxaadg0x7hxv6ns0cs4n-libidn2-2.3.7-bin
vengi-tools> /nix/store/06a91zfm00jsrxaadg0x7hxv6ns0cs4n-libidn2-2.3.7-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/mlg784v9gff2fsaz6y7jm0mg0920z495-libidn2-2.3.7
vengi-tools> /nix/store/mlg784v9gff2fsaz6y7jm0mg0920z495-libidn2-2.3.7 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev
vengi-tools> /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/k414q6msrf9hnx69nvl0wz6yjgj7h2yj-openssl-3.0.14-bin
vengi-tools> /nix/store/k414q6msrf9hnx69nvl0wz6yjgj7h2yj-openssl-3.0.14-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ymhcza3cq2svnn3rm8069xglycfxfaai-openssl-3.0.14
vengi-tools> /nix/store/ymhcza3cq2svnn3rm8069xglycfxfaai-openssl-3.0.14 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/hy5z5glx6y2jj7z8qr4zq4lkggmz210k-libpsl-0.21.5-dev
vengi-tools> /nix/store/hy5z5glx6y2jj7z8qr4zq4lkggmz210k-libpsl-0.21.5-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/fkacg5a0i0rm6303s39rp1bbj78wsm9r-publicsuffix-list-0-unstable-2024-06-19
vengi-tools> /nix/store/fkacg5a0i0rm6303s39rp1bbj78wsm9r-publicsuffix-list-0-unstable-2024-06-19 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/z2h0pig8h21r1drfmsnvn8msmhjjy21w-libpsl-0.21.5-bin
vengi-tools> /nix/store/z2h0pig8h21r1drfmsnvn8msmhjjy21w-libpsl-0.21.5-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/h8h82h997s4z7d9szy4z7kic4vwla191-libpsl-0.21.5
vengi-tools> /nix/store/h8h82h997s4z7d9szy4z7kic4vwla191-libpsl-0.21.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/19dy95ccmgdfk634z495v37c3zp5220x-libssh2-1.11.0-dev
vengi-tools> /nix/store/19dy95ccmgdfk634z495v37c3zp5220x-libssh2-1.11.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/w5d6k4z3b553v0jda5ncw19f7xc2w1rg-libssh2-1.11.0
vengi-tools> /nix/store/w5d6k4z3b553v0jda5ncw19f7xc2w1rg-libssh2-1.11.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/y2asf4aahv0idia8p9wbph4rdd1713c8-zlib-1.3.1
vengi-tools> /nix/store/y2asf4aahv0idia8p9wbph4rdd1713c8-zlib-1.3.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/2j8lrskjf61dzxwwjsy5jkhpiixk91g6-zstd-1.5.6-dev
vengi-tools> /nix/store/2j8lrskjf61dzxwwjsy5jkhpiixk91g6-zstd-1.5.6-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/x1gc4kirr9ab7nppincnc82ng72awj74-zstd-1.5.6-bin
vengi-tools> /nix/store/x1gc4kirr9ab7nppincnc82ng72awj74-zstd-1.5.6-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qabffl2qyph40d9nga29kkkwh1hppp7p-zstd-1.5.6
vengi-tools> /nix/store/qabffl2qyph40d9nga29kkkwh1hppp7p-zstd-1.5.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation
vengi-tools> /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/swldkn66f53s3d94d6zxygh7dpkzfvwh-apple-framework-CoreServices
vengi-tools> /nix/store/swldkn66f53s3d94d6zxygh7dpkzfvwh-apple-framework-CoreServices already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9m716xav6bp2p06pi03i8z7jdjrpgcw4-apple-framework-CFNetwork
vengi-tools> /nix/store/9m716xav6bp2p06pi03i8z7jdjrpgcw4-apple-framework-CFNetwork already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6zdrfgxllf0gvgawc3ry6pwr2dlrhy6l-apple-framework-CoreAudio
vengi-tools> /nix/store/6zdrfgxllf0gvgawc3ry6pwr2dlrhy6l-apple-framework-CoreAudio already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ig38yf6wsqz1hkw8rii60hl41jxwdqpj-apple-framework-CoreData
vengi-tools> /nix/store/ig38yf6wsqz1hkw8rii60hl41jxwdqpj-apple-framework-CoreData already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/z1izj831m8fzvisky4dx20lgli7b2nd9-apple-framework-DiskArbitration
vengi-tools> /nix/store/z1izj831m8fzvisky4dx20lgli7b2nd9-apple-framework-DiskArbitration already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/8450y4x9imha602mbm2l6hg1bgklkngg-apple-framework-NetFS
vengi-tools> /nix/store/8450y4x9imha602mbm2l6hg1bgklkngg-apple-framework-NetFS already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/4zpcwfxvb2lxbilqg7kggkgiydrvqllc-apple-framework-OpenDirectory
vengi-tools> /nix/store/4zpcwfxvb2lxbilqg7kggkgiydrvqllc-apple-framework-OpenDirectory already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/sff487221f7yr0k31gf1l49gk4sfj8dc-apple-framework-ServiceManagement
vengi-tools> /nix/store/sff487221f7yr0k31gf1l49gk4sfj8dc-apple-framework-ServiceManagement already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9fbi14p050dhlgd0msc43kjy76dgs5x9-apple-framework-SystemConfiguration
vengi-tools> /nix/store/9fbi14p050dhlgd0msc43kjy76dgs5x9-apple-framework-SystemConfiguration already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/kh8mmpqim42chc9s12h7hk34v5lnws32-curl-8.9.0-bin
vengi-tools> /nix/store/kh8mmpqim42chc9s12h7hk34v5lnws32-curl-8.9.0-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/r5k1h1777nq0l8hhbb5w6nklj1br5yxb-curl-8.9.0
vengi-tools> /nix/store/r5k1h1777nq0l8hhbb5w6nklj1br5yxb-curl-8.9.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/47l844fsjl1xgyhk0yxk290wyxha087b-enet-1.3.18
vengi-tools> _addToLuaPath called for dir /nix/store/rfwam0npd8wzggznjwi520npg3gb1grr-freetype-2.13.2-dev
vengi-tools> newpath: /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> _addToLuaPath called for dir /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev already parsed
vengi-tools> newpath: /nix/store/4acglm237z7fhbycp6d65zqbfdq8skif-bzip2-1.0.8-dev
vengi-tools> _addToLuaPath called for dir /nix/store/4acglm237z7fhbycp6d65zqbfdq8skif-bzip2-1.0.8-dev
vengi-tools> newpath: /nix/store/6rxmm5daws8r4ffky4dl25l5q2p7kwac-bzip2-1.0.8-bin
vengi-tools> _addToLuaPath called for dir /nix/store/6rxmm5daws8r4ffky4dl25l5q2p7kwac-bzip2-1.0.8-bin
vengi-tools> newpath: /nix/store/a7lfmv89544bsza8348dgy0pamyg6ypy-bzip2-1.0.8
vengi-tools> _addToLuaPath called for dir /nix/store/a7lfmv89544bsza8348dgy0pamyg6ypy-bzip2-1.0.8
vengi-tools> newpath: /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev
vengi-tools> _addToLuaPath called for dir /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev
vengi-tools> /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev already parsed
vengi-tools> newpath: /nix/store/x8qmp1qq7fxjzqh3myakcsj1phiin8fn-libpng-apng-1.6.43-dev
vengi-tools> _addToLuaPath called for dir /nix/store/x8qmp1qq7fxjzqh3myakcsj1phiin8fn-libpng-apng-1.6.43-dev
vengi-tools> newpath: /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> _addToLuaPath called for dir /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev already parsed
vengi-tools> newpath: /nix/store/lvwzk8wjr0nyf0fxwdc7acv00p78yy55-libpng-apng-1.6.43
vengi-tools> _addToLuaPath called for dir /nix/store/lvwzk8wjr0nyf0fxwdc7acv00p78yy55-libpng-apng-1.6.43
vengi-tools> newpath: /nix/store/71anh1b64ln19xgbsmdhvhzjlj5qpi2a-freetype-2.13.2
vengi-tools> _addToLuaPath called for dir /nix/store/71anh1b64ln19xgbsmdhvhzjlj5qpi2a-freetype-2.13.2
vengi-tools> _addToLuaPath called for dir /nix/store/4acglm237z7fhbycp6d65zqbfdq8skif-bzip2-1.0.8-dev
vengi-tools> /nix/store/4acglm237z7fhbycp6d65zqbfdq8skif-bzip2-1.0.8-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6rxmm5daws8r4ffky4dl25l5q2p7kwac-bzip2-1.0.8-bin
vengi-tools> /nix/store/6rxmm5daws8r4ffky4dl25l5q2p7kwac-bzip2-1.0.8-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/a7lfmv89544bsza8348dgy0pamyg6ypy-bzip2-1.0.8
vengi-tools> /nix/store/a7lfmv89544bsza8348dgy0pamyg6ypy-bzip2-1.0.8 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/x8qmp1qq7fxjzqh3myakcsj1phiin8fn-libpng-apng-1.6.43-dev
vengi-tools> /nix/store/x8qmp1qq7fxjzqh3myakcsj1phiin8fn-libpng-apng-1.6.43-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/lvwzk8wjr0nyf0fxwdc7acv00p78yy55-libpng-apng-1.6.43
vengi-tools> /nix/store/lvwzk8wjr0nyf0fxwdc7acv00p78yy55-libpng-apng-1.6.43 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/71anh1b64ln19xgbsmdhvhzjlj5qpi2a-freetype-2.13.2
vengi-tools> /nix/store/71anh1b64ln19xgbsmdhvhzjlj5qpi2a-freetype-2.13.2 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/pp5a9w0zhnxsqxan9rrxdifjizdzxig8-glm-1.0.1
vengi-tools> _addToLuaPath called for dir /nix/store/mf495almybqb99xcih28vfhrmdzvalgk-libjpeg-turbo-3.0.3-dev
vengi-tools> newpath: /nix/store/bpnzvh89837n4y5zpk0ws777h83gqvhj-libjpeg-turbo-3.0.3-bin
vengi-tools> _addToLuaPath called for dir /nix/store/bpnzvh89837n4y5zpk0ws777h83gqvhj-libjpeg-turbo-3.0.3-bin
vengi-tools> newpath: /nix/store/jm1n7lhmlgjxlzjiah20dyw6j8wr6ffh-libjpeg-turbo-3.0.3
vengi-tools> _addToLuaPath called for dir /nix/store/jm1n7lhmlgjxlzjiah20dyw6j8wr6ffh-libjpeg-turbo-3.0.3
vengi-tools> _addToLuaPath called for dir /nix/store/bpnzvh89837n4y5zpk0ws777h83gqvhj-libjpeg-turbo-3.0.3-bin
vengi-tools> /nix/store/bpnzvh89837n4y5zpk0ws777h83gqvhj-libjpeg-turbo-3.0.3-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/jm1n7lhmlgjxlzjiah20dyw6j8wr6ffh-libjpeg-turbo-3.0.3
vengi-tools> /nix/store/jm1n7lhmlgjxlzjiah20dyw6j8wr6ffh-libjpeg-turbo-3.0.3 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6vm8bp4iq6idmy3hwkjfs7xrbpc7wj93-libuv-1.48.0-dev
vengi-tools> newpath: /nix/store/n3gz04x1rblkwqwfzfc2g8dc8mrj480m-libuv-1.48.0
vengi-tools> _addToLuaPath called for dir /nix/store/n3gz04x1rblkwqwfzfc2g8dc8mrj480m-libuv-1.48.0
vengi-tools> _addToLuaPath called for dir /nix/store/n3gz04x1rblkwqwfzfc2g8dc8mrj480m-libuv-1.48.0
vengi-tools> /nix/store/n3gz04x1rblkwqwfzfc2g8dc8mrj480m-libuv-1.48.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/g1rcgh205j47df3v31wdjf9gnz3cwvqw-lua-5.4.6
vengi-tools> _addToLuaPath called for dir /nix/store/95vb4xpy0xr6vvcw2572qki1mi241lss-lzfse-1.0
vengi-tools> _addToLuaPath called for dir /nix/store/j2x92vzqq0n27y109mg3cf1hvsw3adm9-SDL2-2.30.5-dev
vengi-tools> newpath: /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1
vengi-tools> _addToLuaPath called for dir /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1
vengi-tools> newpath: /nix/store/abcs84vch4r8azmz70ah71fjmxbffdx2-libX11-1.8.10-dev
vengi-tools> _addToLuaPath called for dir /nix/store/abcs84vch4r8azmz70ah71fjmxbffdx2-libX11-1.8.10-dev
vengi-tools> newpath: /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1
vengi-tools> _addToLuaPath called for dir /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1
vengi-tools> /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1 already parsed
vengi-tools> newpath: /nix/store/5azs3s108vr4vk5zvmfhnrq51r2azbif-libxcb-1.17.0-dev
vengi-tools> _addToLuaPath called for dir /nix/store/5azs3s108vr4vk5zvmfhnrq51r2azbif-libxcb-1.17.0-dev
vengi-tools> newpath: /nix/store/c8x2mzg8fb998dzkx7l5039bx7ws9i95-libxcb-1.17.0
vengi-tools> _addToLuaPath called for dir /nix/store/c8x2mzg8fb998dzkx7l5039bx7ws9i95-libxcb-1.17.0
vengi-tools> newpath: /nix/store/1cb103bp35xb92y88n6b31h4jkka2yvh-libX11-1.8.10
vengi-tools> _addToLuaPath called for dir /nix/store/1cb103bp35xb92y88n6b31h4jkka2yvh-libX11-1.8.10
vengi-tools> newpath: /nix/store/ylwmmawwhrkg6yz09j93m3lli5d6nhx3-SDL2-2.30.5
vengi-tools> _addToLuaPath called for dir /nix/store/ylwmmawwhrkg6yz09j93m3lli5d6nhx3-SDL2-2.30.5
vengi-tools> _addToLuaPath called for dir /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1
vengi-tools> /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/abcs84vch4r8azmz70ah71fjmxbffdx2-libX11-1.8.10-dev
vengi-tools> /nix/store/abcs84vch4r8azmz70ah71fjmxbffdx2-libX11-1.8.10-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/5azs3s108vr4vk5zvmfhnrq51r2azbif-libxcb-1.17.0-dev
vengi-tools> /nix/store/5azs3s108vr4vk5zvmfhnrq51r2azbif-libxcb-1.17.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/c8x2mzg8fb998dzkx7l5039bx7ws9i95-libxcb-1.17.0
vengi-tools> /nix/store/c8x2mzg8fb998dzkx7l5039bx7ws9i95-libxcb-1.17.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/1cb103bp35xb92y88n6b31h4jkka2yvh-libX11-1.8.10
vengi-tools> /nix/store/1cb103bp35xb92y88n6b31h4jkka2yvh-libX11-1.8.10 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ylwmmawwhrkg6yz09j93m3lli5d6nhx3-SDL2-2.30.5
vengi-tools> /nix/store/ylwmmawwhrkg6yz09j93m3lli5d6nhx3-SDL2-2.30.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/srqj87y3n91fgp2vjvj51gcddjzk1k08-SDL2_mixer-2.8.0-dev
vengi-tools> newpath: /nix/store/j2x92vzqq0n27y109mg3cf1hvsw3adm9-SDL2-2.30.5-dev
vengi-tools> _addToLuaPath called for dir /nix/store/j2x92vzqq0n27y109mg3cf1hvsw3adm9-SDL2-2.30.5-dev
vengi-tools> /nix/store/j2x92vzqq0n27y109mg3cf1hvsw3adm9-SDL2-2.30.5-dev already parsed
vengi-tools> newpath: /nix/store/0waywzlnixg1dlmzzqp2mns1nh17xdba-flac-1.4.3-dev
vengi-tools> _addToLuaPath called for dir /nix/store/0waywzlnixg1dlmzzqp2mns1nh17xdba-flac-1.4.3-dev
vengi-tools> newpath: /nix/store/csp397ih1ips1jz2cchf2wgb1cx6yxw0-flac-1.4.3-bin
vengi-tools> _addToLuaPath called for dir /nix/store/csp397ih1ips1jz2cchf2wgb1cx6yxw0-flac-1.4.3-bin
vengi-tools> newpath: /nix/store/i4vx2rz7nhpvgs7kqnb0ar166fl2abvj-flac-1.4.3
vengi-tools> _addToLuaPath called for dir /nix/store/i4vx2rz7nhpvgs7kqnb0ar166fl2abvj-flac-1.4.3
vengi-tools> newpath: /nix/store/w76wm3zsc31iajzk4kjgssphisz3z7c3-fluidsynth-2.3.5-dev
vengi-tools> _addToLuaPath called for dir /nix/store/w76wm3zsc31iajzk4kjgssphisz3z7c3-fluidsynth-2.3.5-dev
vengi-tools> newpath: /nix/store/kh786jqz3nzp6nzx73bpff6fc9w25pfh-fluidsynth-2.3.5
vengi-tools> _addToLuaPath called for dir /nix/store/kh786jqz3nzp6nzx73bpff6fc9w25pfh-fluidsynth-2.3.5
vengi-tools> newpath: /nix/store/k7gxinpd2xbff8qhrj55jvpfq1b9z4pq-libmodplug-0.8.9.0-dev
vengi-tools> _addToLuaPath called for dir /nix/store/k7gxinpd2xbff8qhrj55jvpfq1b9z4pq-libmodplug-0.8.9.0-dev
vengi-tools> newpath: /nix/store/9smnhws20aqm9xkgf9x8f0grn3gab0f0-libmodplug-0.8.9.0
vengi-tools> _addToLuaPath called for dir /nix/store/9smnhws20aqm9xkgf9x8f0grn3gab0f0-libmodplug-0.8.9.0
vengi-tools> newpath: /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev
vengi-tools> _addToLuaPath called for dir /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev
vengi-tools> newpath: /nix/store/f5ynvqvl9wrc9ql47yrlm2c54qszqdb2-libogg-1.3.5
vengi-tools> _addToLuaPath called for dir /nix/store/f5ynvqvl9wrc9ql47yrlm2c54qszqdb2-libogg-1.3.5
vengi-tools> newpath: /nix/store/1ra8zp7q03p7axk370m1nfyaqlm86qm5-libvorbis-1.3.7-dev
vengi-tools> _addToLuaPath called for dir /nix/store/1ra8zp7q03p7axk370m1nfyaqlm86qm5-libvorbis-1.3.7-dev
vengi-tools> newpath: /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev
vengi-tools> _addToLuaPath called for dir /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev
vengi-tools> /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev already parsed
vengi-tools> newpath: /nix/store/bqwnvlk0ybkzdl8456xdiq54b5mki445-libvorbis-1.3.7
vengi-tools> _addToLuaPath called for dir /nix/store/bqwnvlk0ybkzdl8456xdiq54b5mki445-libvorbis-1.3.7
vengi-tools> newpath: /nix/store/qwh7xsccihic6wvaadjsx5z3vbfn0kjy-mpg123-1.32.6-dev
vengi-tools> _addToLuaPath called for dir /nix/store/qwh7xsccihic6wvaadjsx5z3vbfn0kjy-mpg123-1.32.6-dev
vengi-tools> newpath: /nix/store/kzy3s9288j2i1698157zyy96qx5vibry-mpg123-1.32.6
vengi-tools> _addToLuaPath called for dir /nix/store/kzy3s9288j2i1698157zyy96qx5vibry-mpg123-1.32.6
vengi-tools> newpath: /nix/store/jk0nj18qw0pmk827hk9g0qzpcxic4d7h-opusfile-0.12-dev
vengi-tools> _addToLuaPath called for dir /nix/store/jk0nj18qw0pmk827hk9g0qzpcxic4d7h-opusfile-0.12-dev
vengi-tools> newpath: /nix/store/az44bg5p0sf77q3di1ggw44ag9r80kfp-libopus-1.5.2-dev
vengi-tools> _addToLuaPath called for dir /nix/store/az44bg5p0sf77q3di1ggw44ag9r80kfp-libopus-1.5.2-dev
vengi-tools> newpath: /nix/store/5v5j6i11s0xcfbvqqppipww8bq76csin-libopus-1.5.2
vengi-tools> _addToLuaPath called for dir /nix/store/5v5j6i11s0xcfbvqqppipww8bq76csin-libopus-1.5.2
vengi-tools> newpath: /nix/store/73q80cfk3qh90isbapf7s83d7kz9q2hk-opusfile-0.12
vengi-tools> _addToLuaPath called for dir /nix/store/73q80cfk3qh90isbapf7s83d7kz9q2hk-opusfile-0.12
vengi-tools> newpath: /nix/store/yhknz1blfzx3vy2rik67b777xk7px823-smpeg2-unstable-2022-05-26-dev
vengi-tools> _addToLuaPath called for dir /nix/store/yhknz1blfzx3vy2rik67b777xk7px823-smpeg2-unstable-2022-05-26-dev
vengi-tools> newpath: /nix/store/hvq2m3qy6cdhd6kw7hy0sz18ifvx50ma-smpeg2-unstable-2022-05-26
vengi-tools> _addToLuaPath called for dir /nix/store/hvq2m3qy6cdhd6kw7hy0sz18ifvx50ma-smpeg2-unstable-2022-05-26
vengi-tools> newpath: /nix/store/q8aif3xv677w2bjqriz3dzlzpwk2q9c2-timidity-2.15.0
vengi-tools> _addToLuaPath called for dir /nix/store/q8aif3xv677w2bjqriz3dzlzpwk2q9c2-timidity-2.15.0
vengi-tools> newpath: /nix/store/yc3qg7kv93vb2cj5awfbrzfmdp74j9wj-SDL2_mixer-2.8.0
vengi-tools> _addToLuaPath called for dir /nix/store/yc3qg7kv93vb2cj5awfbrzfmdp74j9wj-SDL2_mixer-2.8.0
vengi-tools> _addToLuaPath called for dir /nix/store/0waywzlnixg1dlmzzqp2mns1nh17xdba-flac-1.4.3-dev
vengi-tools> /nix/store/0waywzlnixg1dlmzzqp2mns1nh17xdba-flac-1.4.3-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/csp397ih1ips1jz2cchf2wgb1cx6yxw0-flac-1.4.3-bin
vengi-tools> /nix/store/csp397ih1ips1jz2cchf2wgb1cx6yxw0-flac-1.4.3-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/i4vx2rz7nhpvgs7kqnb0ar166fl2abvj-flac-1.4.3
vengi-tools> /nix/store/i4vx2rz7nhpvgs7kqnb0ar166fl2abvj-flac-1.4.3 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/w76wm3zsc31iajzk4kjgssphisz3z7c3-fluidsynth-2.3.5-dev
vengi-tools> /nix/store/w76wm3zsc31iajzk4kjgssphisz3z7c3-fluidsynth-2.3.5-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/kh786jqz3nzp6nzx73bpff6fc9w25pfh-fluidsynth-2.3.5
vengi-tools> /nix/store/kh786jqz3nzp6nzx73bpff6fc9w25pfh-fluidsynth-2.3.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/k7gxinpd2xbff8qhrj55jvpfq1b9z4pq-libmodplug-0.8.9.0-dev
vengi-tools> /nix/store/k7gxinpd2xbff8qhrj55jvpfq1b9z4pq-libmodplug-0.8.9.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9smnhws20aqm9xkgf9x8f0grn3gab0f0-libmodplug-0.8.9.0
vengi-tools> /nix/store/9smnhws20aqm9xkgf9x8f0grn3gab0f0-libmodplug-0.8.9.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev
vengi-tools> /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/f5ynvqvl9wrc9ql47yrlm2c54qszqdb2-libogg-1.3.5
vengi-tools> /nix/store/f5ynvqvl9wrc9ql47yrlm2c54qszqdb2-libogg-1.3.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/1ra8zp7q03p7axk370m1nfyaqlm86qm5-libvorbis-1.3.7-dev
vengi-tools> /nix/store/1ra8zp7q03p7axk370m1nfyaqlm86qm5-libvorbis-1.3.7-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/bqwnvlk0ybkzdl8456xdiq54b5mki445-libvorbis-1.3.7
vengi-tools> /nix/store/bqwnvlk0ybkzdl8456xdiq54b5mki445-libvorbis-1.3.7 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qwh7xsccihic6wvaadjsx5z3vbfn0kjy-mpg123-1.32.6-dev
vengi-tools> /nix/store/qwh7xsccihic6wvaadjsx5z3vbfn0kjy-mpg123-1.32.6-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/kzy3s9288j2i1698157zyy96qx5vibry-mpg123-1.32.6
vengi-tools> /nix/store/kzy3s9288j2i1698157zyy96qx5vibry-mpg123-1.32.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/jk0nj18qw0pmk827hk9g0qzpcxic4d7h-opusfile-0.12-dev
vengi-tools> /nix/store/jk0nj18qw0pmk827hk9g0qzpcxic4d7h-opusfile-0.12-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/az44bg5p0sf77q3di1ggw44ag9r80kfp-libopus-1.5.2-dev
vengi-tools> /nix/store/az44bg5p0sf77q3di1ggw44ag9r80kfp-libopus-1.5.2-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/5v5j6i11s0xcfbvqqppipww8bq76csin-libopus-1.5.2
vengi-tools> /nix/store/5v5j6i11s0xcfbvqqppipww8bq76csin-libopus-1.5.2 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/73q80cfk3qh90isbapf7s83d7kz9q2hk-opusfile-0.12
vengi-tools> /nix/store/73q80cfk3qh90isbapf7s83d7kz9q2hk-opusfile-0.12 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/yhknz1blfzx3vy2rik67b777xk7px823-smpeg2-unstable-2022-05-26-dev
vengi-tools> /nix/store/yhknz1blfzx3vy2rik67b777xk7px823-smpeg2-unstable-2022-05-26-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/hvq2m3qy6cdhd6kw7hy0sz18ifvx50ma-smpeg2-unstable-2022-05-26
vengi-tools> /nix/store/hvq2m3qy6cdhd6kw7hy0sz18ifvx50ma-smpeg2-unstable-2022-05-26 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/q8aif3xv677w2bjqriz3dzlzpwk2q9c2-timidity-2.15.0
vengi-tools> /nix/store/q8aif3xv677w2bjqriz3dzlzpwk2q9c2-timidity-2.15.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/yc3qg7kv93vb2cj5awfbrzfmdp74j9wj-SDL2_mixer-2.8.0
vengi-tools> /nix/store/yc3qg7kv93vb2cj5awfbrzfmdp74j9wj-SDL2_mixer-2.8.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/0kp8cy09k246pywyg9471mi20531kkx9-apple-framework-Carbon-11.0.0
vengi-tools> newpath: /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> newpath: /nix/store/nfvkz6dnkz825ijq3k1y5pvqb8rj8bim-apple-framework-ColorSync-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/nfvkz6dnkz825ijq3k1y5pvqb8rj8bim-apple-framework-ColorSync-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> newpath: /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/hpxlcc5q3m67022rkgr91zg7v5xqhr6s-apple-lib-libDER
vengi-tools> _addToLuaPath called for dir /nix/store/hpxlcc5q3m67022rkgr91zg7v5xqhr6s-apple-lib-libDER
vengi-tools> newpath: /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> newpath: /nix/store/7wy71bzdhj2cl4v2wbmcb0bll4vmwazg-apple-framework-CFNetwork-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/7wy71bzdhj2cl4v2wbmcb0bll4vmwazg-apple-framework-CFNetwork-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/0r2i1b84m2ab79pj92f77k66va213gqb-apple-framework-CoreAudio-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/0r2i1b84m2ab79pj92f77k66va213gqb-apple-framework-CoreAudio-11.0.0
vengi-tools> newpath: /nix/store/cly23c6q2mw36s2icanq0xs9sha5ai5c-apple-framework-CoreAudioTypes-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/cly23c6q2mw36s2icanq0xs9sha5ai5c-apple-framework-CoreAudioTypes-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/js33ymxj6i4abx729iqdqmq8wypr9x2n-apple-framework-DiskArbitration-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/js33ymxj6i4abx729iqdqmq8wypr9x2n-apple-framework-DiskArbitration-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zlm2lwkpvllp1lnx6cgynhnj1vil9r2c-apple-framework-NetFS-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zlm2lwkpvllp1lnx6cgynhnj1vil9r2c-apple-framework-NetFS-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0 already parsed
vengi-tools> newpath: /nix/store/9jklh2zmy9da8q7sbaypijh50mwlqavp-apple-framework-ServiceManagement-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/9jklh2zmy9da8q7sbaypijh50mwlqavp-apple-framework-ServiceManagement-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0 already parsed
vengi-tools> newpath: /nix/store/97sx5m5b50dzx6mrzy0i2gqf3h6qm0kx-apple-framework-CoreText-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/97sx5m5b50dzx6mrzy0i2gqf3h6qm0kx-apple-framework-CoreText-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> newpath: /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> newpath: /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0 already parsed
vengi-tools> newpath: /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> newpath: /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0 already parsed
vengi-tools> newpath: /nix/store/p7yxi7jwfyjm0ap3sgyz59xaf84xa0sv-apple-framework-Combine-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/p7yxi7jwfyjm0ap3sgyz59xaf84xa0sv-apple-framework-Combine-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> newpath: /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0 already parsed
vengi-tools> newpath: /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0
vengi-tools> /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0 already parsed
vengi-tools> newpath: /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/4ks45iqxy25z42r9nxaijy1wkyz03nfv-apple-framework-QuartzCore-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/4ks45iqxy25z42r9nxaijy1wkyz03nfv-apple-framework-QuartzCore-11.0.0
vengi-tools> newpath: /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0 already parsed
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> newpath: /nix/store/08zk8ys7d9w8bgjmqhi782yzks1c5gn2-apple-framework-CoreImage-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/08zk8ys7d9w8bgjmqhi782yzks1c5gn2-apple-framework-CoreImage-11.0.0
vengi-tools> newpath: /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0 already parsed
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> newpath: /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0
vengi-tools> newpath: /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0 already parsed
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> newpath: /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> newpath: /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> newpath: /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0 already parsed
vengi-tools> newpath: /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> newpath: /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0 already parsed
vengi-tools> newpath: /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0
vengi-tools> /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0 already parsed
vengi-tools> newpath: /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0 already parsed
vengi-tools> newpath: /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0 already parsed
vengi-tools> newpath: /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0
vengi-tools> /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0 already parsed
vengi-tools> newpath: /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0 already parsed
vengi-tools> newpath: /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> newpath: /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0 already parsed
vengi-tools> newpath: /nix/store/qmfs5aflhl12cy5d2vgkpl59qn648xky-apple-framework-OpenCL-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/qmfs5aflhl12cy5d2vgkpl59qn648xky-apple-framework-OpenCL-11.0.0
vengi-tools> newpath: /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0 already parsed
vengi-tools> newpath: /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0 already parsed
vengi-tools> newpath: /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0 already parsed
vengi-tools> newpath: /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0 already parsed
vengi-tools> newpath: /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> _addToLuaPath called for dir /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/nfvkz6dnkz825ijq3k1y5pvqb8rj8bim-apple-framework-ColorSync-11.0.0
vengi-tools> /nix/store/nfvkz6dnkz825ijq3k1y5pvqb8rj8bim-apple-framework-ColorSync-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0
vengi-tools> /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/hpxlcc5q3m67022rkgr91zg7v5xqhr6s-apple-lib-libDER
vengi-tools> /nix/store/hpxlcc5q3m67022rkgr91zg7v5xqhr6s-apple-lib-libDER already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/7wy71bzdhj2cl4v2wbmcb0bll4vmwazg-apple-framework-CFNetwork-11.0.0
vengi-tools> /nix/store/7wy71bzdhj2cl4v2wbmcb0bll4vmwazg-apple-framework-CFNetwork-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/0r2i1b84m2ab79pj92f77k66va213gqb-apple-framework-CoreAudio-11.0.0
vengi-tools> /nix/store/0r2i1b84m2ab79pj92f77k66va213gqb-apple-framework-CoreAudio-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/cly23c6q2mw36s2icanq0xs9sha5ai5c-apple-framework-CoreAudioTypes-11.0.0
vengi-tools> /nix/store/cly23c6q2mw36s2icanq0xs9sha5ai5c-apple-framework-CoreAudioTypes-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/js33ymxj6i4abx729iqdqmq8wypr9x2n-apple-framework-DiskArbitration-11.0.0
vengi-tools> /nix/store/js33ymxj6i4abx729iqdqmq8wypr9x2n-apple-framework-DiskArbitration-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/zlm2lwkpvllp1lnx6cgynhnj1vil9r2c-apple-framework-NetFS-11.0.0
vengi-tools> /nix/store/zlm2lwkpvllp1lnx6cgynhnj1vil9r2c-apple-framework-NetFS-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9jklh2zmy9da8q7sbaypijh50mwlqavp-apple-framework-ServiceManagement-11.0.0
vengi-tools> /nix/store/9jklh2zmy9da8q7sbaypijh50mwlqavp-apple-framework-ServiceManagement-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/97sx5m5b50dzx6mrzy0i2gqf3h6qm0kx-apple-framework-CoreText-11.0.0
vengi-tools> /nix/store/97sx5m5b50dzx6mrzy0i2gqf3h6qm0kx-apple-framework-CoreText-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0
vengi-tools> /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/p7yxi7jwfyjm0ap3sgyz59xaf84xa0sv-apple-framework-Combine-11.0.0
vengi-tools> /nix/store/p7yxi7jwfyjm0ap3sgyz59xaf84xa0sv-apple-framework-Combine-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/4ks45iqxy25z42r9nxaijy1wkyz03nfv-apple-framework-QuartzCore-11.0.0
vengi-tools> /nix/store/4ks45iqxy25z42r9nxaijy1wkyz03nfv-apple-framework-QuartzCore-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/08zk8ys7d9w8bgjmqhi782yzks1c5gn2-apple-framework-CoreImage-11.0.0
vengi-tools> /nix/store/08zk8ys7d9w8bgjmqhi782yzks1c5gn2-apple-framework-CoreImage-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0
vengi-tools> /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qmfs5aflhl12cy5d2vgkpl59qn648xky-apple-framework-OpenCL-11.0.0
vengi-tools> /nix/store/qmfs5aflhl12cy5d2vgkpl59qn648xky-apple-framework-OpenCL-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6
vengi-tools> /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/j6m8g36w0im5jbzi506lfyr739xl9pc3-pkg-config-wrapper-0.29.2
vengi-tools> /nix/store/j6m8g36w0im5jbzi506lfyr739xl9pc3-pkg-config-wrapper-0.29.2 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/xr9gr2k9wsmpgwgydxjnajgyf9dqy5p9-ninja-1.12.1
vengi-tools> /nix/store/xr9gr2k9wsmpgwgydxjnajgyf9dqy5p9-ninja-1.12.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/dc7kp6g4s76jlfjhjdpibjfc8pglhlcs-python3-3.12.4
vengi-tools> /nix/store/dc7kp6g4s76jlfjhjdpibjfc8pglhlcs-python3-3.12.4 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/5z9am2zxz4pkvd4w1dv053gk2kd87wsa-make-shell-wrapper-hook
vengi-tools> /nix/store/5z9am2zxz4pkvd4w1dv053gk2kd87wsa-make-shell-wrapper-hook already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/shifn7yw3mk9dkjqg8d3b0y54ffb9pbz-die-hook
vengi-tools> /nix/store/shifn7yw3mk9dkjqg8d3b0y54ffb9pbz-die-hook already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/7xfaxcyzfnqy61lcnb3ggsav171cbp98-sdkroot-10.12.4
vengi-tools> /nix/store/7xfaxcyzfnqy61lcnb3ggsav171cbp98-sdkroot-10.12.4 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
vengi-tools> _addToLuaPath called for dir /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
vengi-tools> _addToLuaPath called for dir /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
vengi-tools> _addToLuaPath called for dir /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
vengi-tools> _addToLuaPath called for dir /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
vengi-tools> _addToLuaPath called for dir /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
vengi-tools> _addToLuaPath called for dir /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
vengi-tools> _addToLuaPath called for dir /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
vengi-tools> _addToLuaPath called for dir /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
vengi-tools> _addToLuaPath called for dir /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
vengi-tools> _addToLuaPath called for dir /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
vengi-tools> _addToLuaPath called for dir /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
vengi-tools> _addToLuaPath called for dir /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
vengi-tools> _addToLuaPath called for dir /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6
vengi-tools> /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/zq47jmz0ymngphcwwqzmg2is3q9lrfki-cctools-binutils-darwin-wrapper-1010.6
vengi-tools> /nix/store/zq47jmz0ymngphcwwqzmg2is3q9lrfki-cctools-binutils-darwin-wrapper-1010.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/p89f52rwjz8h9ik440z25nhwj67210jq-libcxx-16.0.6-dev
vengi-tools> /nix/store/p89f52rwjz8h9ik440z25nhwj67210jq-libcxx-16.0.6-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/w5g9607qrgwd43v7arg9wb41p1knj4pv-libcxx-16.0.6
vengi-tools> /nix/store/w5g9607qrgwd43v7arg9wb41p1knj4pv-libcxx-16.0.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9iqck1qiajvi3zqgda2mzl59x9asq5ri-compiler-rt-libc-16.0.6-dev
vengi-tools> /nix/store/9iqck1qiajvi3zqgda2mzl59x9asq5ri-compiler-rt-libc-16.0.6-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/k7y46drmlwa84b5y41psa6z26vr9iv5b-compiler-rt-libc-16.0.6
vengi-tools> /nix/store/k7y46drmlwa84b5y41psa6z26vr9iv5b-compiler-rt-libc-16.0.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/wjcdw95wk62gda5b5y3zvw11plrrg236-binutils-2.42-dev
vengi-tools> /nix/store/wjcdw95wk62gda5b5y3zvw11plrrg236-binutils-2.42-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/3ks3lj5rkr96726z9j9v4wp9jr4ikl7w-binutils-2.42-lib
vengi-tools> /nix/store/3ks3lj5rkr96726z9j9v4wp9jr4ikl7w-binutils-2.42-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/avx55l178xz7b33rbam6mcmbfd53p1l3-binutils-2.42
vengi-tools> /nix/store/avx55l178xz7b33rbam6mcmbfd53p1l3-binutils-2.42 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9npgzkrm4xbls6n73dc2rwpw3wxy4gfw-libdwarf-0.9.2-dev
vengi-tools> /nix/store/9npgzkrm4xbls6n73dc2rwpw3wxy4gfw-libdwarf-0.9.2-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/i4wnvkkghnfjhqb6glkds3ivzh0wyrs0-libdwarf-0.9.2-bin
vengi-tools> /nix/store/i4wnvkkghnfjhqb6glkds3ivzh0wyrs0-libdwarf-0.9.2-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/bjs188fz7992bh7wg19qgv28n6fmd7j4-libdwarf-0.9.2-lib
vengi-tools> /nix/store/bjs188fz7992bh7wg19qgv28n6fmd7j4-libdwarf-0.9.2-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/m6r07vp9fj58y6f8zly9bhq4xjxp4dkj-backward-1.6
vengi-tools> /nix/store/m6r07vp9fj58y6f8zly9bhq4xjxp4dkj-backward-1.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/3vbnp9yw7v9gpd43m5saclyzchrb5w2k-curl-8.9.0-dev
vengi-tools> /nix/store/3vbnp9yw7v9gpd43m5saclyzchrb5w2k-curl-8.9.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev
vengi-tools> /nix/store/f6szp72lkansr9vby8fs1z5qslwvmmrn-brotli-1.1.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/207rn8bbg05mcr37fpwdlmwlpq2m0q20-brotli-1.1.0-lib
vengi-tools> /nix/store/207rn8bbg05mcr37fpwdlmwlpq2m0q20-brotli-1.1.0-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/klmg946zgmbarjg3hxmv91bnc7sdazjg-brotli-1.1.0
vengi-tools> /nix/store/klmg946zgmbarjg3hxmv91bnc7sdazjg-brotli-1.1.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/066lp11lnpwfb3x4spbf7p1plsm5d30a-libkrb5-1.21.3-dev
vengi-tools> /nix/store/066lp11lnpwfb3x4spbf7p1plsm5d30a-libkrb5-1.21.3-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/r5k5iypa1rrq98bsj6xk9y3j4ym4y9ga-apple-lib-xpc
vengi-tools> /nix/store/r5k5iypa1rrq98bsj6xk9y3j4ym4y9ga-apple-lib-xpc already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/688hcxpf6mb7aiwk91mincwvvv0mbi50-apple-framework-Kerberos
vengi-tools> /nix/store/688hcxpf6mb7aiwk91mincwvvv0mbi50-apple-framework-Kerberos already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/364ag7brv8w4h347a3dh70bm5jhnwda7-libkrb5-1.21.3
vengi-tools> /nix/store/364ag7brv8w4h347a3dh70bm5jhnwda7-libkrb5-1.21.3 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ppq953ymqid141a697d9d26ai0411n7z-nghttp2-1.62.1-dev
vengi-tools> /nix/store/ppq953ymqid141a697d9d26ai0411n7z-nghttp2-1.62.1-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/i25lx6vyk8khpxh4zq68hs37jmxpghpg-nghttp2-1.62.1-lib
vengi-tools> /nix/store/i25lx6vyk8khpxh4zq68hs37jmxpghpg-nghttp2-1.62.1-lib already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/zhx6v50szv3lmn7b9hn8awhyw4nxrfmk-nghttp2-1.62.1
vengi-tools> /nix/store/zhx6v50szv3lmn7b9hn8awhyw4nxrfmk-nghttp2-1.62.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/r81207w7d8qcznqpw5fdqz0k6q3n9204-libidn2-2.3.7-dev
vengi-tools> /nix/store/r81207w7d8qcznqpw5fdqz0k6q3n9204-libidn2-2.3.7-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/06a91zfm00jsrxaadg0x7hxv6ns0cs4n-libidn2-2.3.7-bin
vengi-tools> /nix/store/06a91zfm00jsrxaadg0x7hxv6ns0cs4n-libidn2-2.3.7-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/mlg784v9gff2fsaz6y7jm0mg0920z495-libidn2-2.3.7
vengi-tools> /nix/store/mlg784v9gff2fsaz6y7jm0mg0920z495-libidn2-2.3.7 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev
vengi-tools> /nix/store/h1k719lpdpbjhlv0g8q31l1f3d9pxvl3-openssl-3.0.14-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/k414q6msrf9hnx69nvl0wz6yjgj7h2yj-openssl-3.0.14-bin
vengi-tools> /nix/store/k414q6msrf9hnx69nvl0wz6yjgj7h2yj-openssl-3.0.14-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ymhcza3cq2svnn3rm8069xglycfxfaai-openssl-3.0.14
vengi-tools> /nix/store/ymhcza3cq2svnn3rm8069xglycfxfaai-openssl-3.0.14 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/hy5z5glx6y2jj7z8qr4zq4lkggmz210k-libpsl-0.21.5-dev
vengi-tools> /nix/store/hy5z5glx6y2jj7z8qr4zq4lkggmz210k-libpsl-0.21.5-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/fkacg5a0i0rm6303s39rp1bbj78wsm9r-publicsuffix-list-0-unstable-2024-06-19
vengi-tools> /nix/store/fkacg5a0i0rm6303s39rp1bbj78wsm9r-publicsuffix-list-0-unstable-2024-06-19 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/z2h0pig8h21r1drfmsnvn8msmhjjy21w-libpsl-0.21.5-bin
vengi-tools> /nix/store/z2h0pig8h21r1drfmsnvn8msmhjjy21w-libpsl-0.21.5-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/h8h82h997s4z7d9szy4z7kic4vwla191-libpsl-0.21.5
vengi-tools> /nix/store/h8h82h997s4z7d9szy4z7kic4vwla191-libpsl-0.21.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/19dy95ccmgdfk634z495v37c3zp5220x-libssh2-1.11.0-dev
vengi-tools> /nix/store/19dy95ccmgdfk634z495v37c3zp5220x-libssh2-1.11.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/w5d6k4z3b553v0jda5ncw19f7xc2w1rg-libssh2-1.11.0
vengi-tools> /nix/store/w5d6k4z3b553v0jda5ncw19f7xc2w1rg-libssh2-1.11.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev
vengi-tools> /nix/store/z3wma573hv6jsdh4zfk494821yz0blj8-zlib-1.3.1-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/y2asf4aahv0idia8p9wbph4rdd1713c8-zlib-1.3.1
vengi-tools> /nix/store/y2asf4aahv0idia8p9wbph4rdd1713c8-zlib-1.3.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/2j8lrskjf61dzxwwjsy5jkhpiixk91g6-zstd-1.5.6-dev
vengi-tools> /nix/store/2j8lrskjf61dzxwwjsy5jkhpiixk91g6-zstd-1.5.6-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/x1gc4kirr9ab7nppincnc82ng72awj74-zstd-1.5.6-bin
vengi-tools> /nix/store/x1gc4kirr9ab7nppincnc82ng72awj74-zstd-1.5.6-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qabffl2qyph40d9nga29kkkwh1hppp7p-zstd-1.5.6
vengi-tools> /nix/store/qabffl2qyph40d9nga29kkkwh1hppp7p-zstd-1.5.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation
vengi-tools> /nix/store/sjcgan46gywjw0c33by0fspx58xsb0y4-apple-framework-CoreFoundation already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/swldkn66f53s3d94d6zxygh7dpkzfvwh-apple-framework-CoreServices
vengi-tools> /nix/store/swldkn66f53s3d94d6zxygh7dpkzfvwh-apple-framework-CoreServices already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9m716xav6bp2p06pi03i8z7jdjrpgcw4-apple-framework-CFNetwork
vengi-tools> /nix/store/9m716xav6bp2p06pi03i8z7jdjrpgcw4-apple-framework-CFNetwork already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6zdrfgxllf0gvgawc3ry6pwr2dlrhy6l-apple-framework-CoreAudio
vengi-tools> /nix/store/6zdrfgxllf0gvgawc3ry6pwr2dlrhy6l-apple-framework-CoreAudio already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit
vengi-tools> /nix/store/gxprc59y1x4n8c3kimjlh505gvlfa67k-apple-framework-IOKit already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ig38yf6wsqz1hkw8rii60hl41jxwdqpj-apple-framework-CoreData
vengi-tools> /nix/store/ig38yf6wsqz1hkw8rii60hl41jxwdqpj-apple-framework-CoreData already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/z1izj831m8fzvisky4dx20lgli7b2nd9-apple-framework-DiskArbitration
vengi-tools> /nix/store/z1izj831m8fzvisky4dx20lgli7b2nd9-apple-framework-DiskArbitration already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/8450y4x9imha602mbm2l6hg1bgklkngg-apple-framework-NetFS
vengi-tools> /nix/store/8450y4x9imha602mbm2l6hg1bgklkngg-apple-framework-NetFS already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/4zpcwfxvb2lxbilqg7kggkgiydrvqllc-apple-framework-OpenDirectory
vengi-tools> /nix/store/4zpcwfxvb2lxbilqg7kggkgiydrvqllc-apple-framework-OpenDirectory already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security
vengi-tools> /nix/store/ybkba73js2lrckr81j2db9qiarfzmyrf-apple-framework-Security already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/sff487221f7yr0k31gf1l49gk4sfj8dc-apple-framework-ServiceManagement
vengi-tools> /nix/store/sff487221f7yr0k31gf1l49gk4sfj8dc-apple-framework-ServiceManagement already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9fbi14p050dhlgd0msc43kjy76dgs5x9-apple-framework-SystemConfiguration
vengi-tools> /nix/store/9fbi14p050dhlgd0msc43kjy76dgs5x9-apple-framework-SystemConfiguration already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/kh8mmpqim42chc9s12h7hk34v5lnws32-curl-8.9.0-bin
vengi-tools> /nix/store/kh8mmpqim42chc9s12h7hk34v5lnws32-curl-8.9.0-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/r5k1h1777nq0l8hhbb5w6nklj1br5yxb-curl-8.9.0
vengi-tools> /nix/store/r5k1h1777nq0l8hhbb5w6nklj1br5yxb-curl-8.9.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/47l844fsjl1xgyhk0yxk290wyxha087b-enet-1.3.18
vengi-tools> /nix/store/47l844fsjl1xgyhk0yxk290wyxha087b-enet-1.3.18 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/rfwam0npd8wzggznjwi520npg3gb1grr-freetype-2.13.2-dev
vengi-tools> /nix/store/rfwam0npd8wzggznjwi520npg3gb1grr-freetype-2.13.2-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/4acglm237z7fhbycp6d65zqbfdq8skif-bzip2-1.0.8-dev
vengi-tools> /nix/store/4acglm237z7fhbycp6d65zqbfdq8skif-bzip2-1.0.8-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6rxmm5daws8r4ffky4dl25l5q2p7kwac-bzip2-1.0.8-bin
vengi-tools> /nix/store/6rxmm5daws8r4ffky4dl25l5q2p7kwac-bzip2-1.0.8-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/a7lfmv89544bsza8348dgy0pamyg6ypy-bzip2-1.0.8
vengi-tools> /nix/store/a7lfmv89544bsza8348dgy0pamyg6ypy-bzip2-1.0.8 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/x8qmp1qq7fxjzqh3myakcsj1phiin8fn-libpng-apng-1.6.43-dev
vengi-tools> /nix/store/x8qmp1qq7fxjzqh3myakcsj1phiin8fn-libpng-apng-1.6.43-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/lvwzk8wjr0nyf0fxwdc7acv00p78yy55-libpng-apng-1.6.43
vengi-tools> /nix/store/lvwzk8wjr0nyf0fxwdc7acv00p78yy55-libpng-apng-1.6.43 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/71anh1b64ln19xgbsmdhvhzjlj5qpi2a-freetype-2.13.2
vengi-tools> /nix/store/71anh1b64ln19xgbsmdhvhzjlj5qpi2a-freetype-2.13.2 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/pp5a9w0zhnxsqxan9rrxdifjizdzxig8-glm-1.0.1
vengi-tools> /nix/store/pp5a9w0zhnxsqxan9rrxdifjizdzxig8-glm-1.0.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/mf495almybqb99xcih28vfhrmdzvalgk-libjpeg-turbo-3.0.3-dev
vengi-tools> /nix/store/mf495almybqb99xcih28vfhrmdzvalgk-libjpeg-turbo-3.0.3-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/bpnzvh89837n4y5zpk0ws777h83gqvhj-libjpeg-turbo-3.0.3-bin
vengi-tools> /nix/store/bpnzvh89837n4y5zpk0ws777h83gqvhj-libjpeg-turbo-3.0.3-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/jm1n7lhmlgjxlzjiah20dyw6j8wr6ffh-libjpeg-turbo-3.0.3
vengi-tools> /nix/store/jm1n7lhmlgjxlzjiah20dyw6j8wr6ffh-libjpeg-turbo-3.0.3 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6vm8bp4iq6idmy3hwkjfs7xrbpc7wj93-libuv-1.48.0-dev
vengi-tools> /nix/store/6vm8bp4iq6idmy3hwkjfs7xrbpc7wj93-libuv-1.48.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/n3gz04x1rblkwqwfzfc2g8dc8mrj480m-libuv-1.48.0
vengi-tools> /nix/store/n3gz04x1rblkwqwfzfc2g8dc8mrj480m-libuv-1.48.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/g1rcgh205j47df3v31wdjf9gnz3cwvqw-lua-5.4.6
vengi-tools> /nix/store/g1rcgh205j47df3v31wdjf9gnz3cwvqw-lua-5.4.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/95vb4xpy0xr6vvcw2572qki1mi241lss-lzfse-1.0
vengi-tools> /nix/store/95vb4xpy0xr6vvcw2572qki1mi241lss-lzfse-1.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/j2x92vzqq0n27y109mg3cf1hvsw3adm9-SDL2-2.30.5-dev
vengi-tools> /nix/store/j2x92vzqq0n27y109mg3cf1hvsw3adm9-SDL2-2.30.5-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1
vengi-tools> /nix/store/0y2gkvph05ph27axpp9aj6ppk5id9h1r-xorgproto-2024.1 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/abcs84vch4r8azmz70ah71fjmxbffdx2-libX11-1.8.10-dev
vengi-tools> /nix/store/abcs84vch4r8azmz70ah71fjmxbffdx2-libX11-1.8.10-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/5azs3s108vr4vk5zvmfhnrq51r2azbif-libxcb-1.17.0-dev
vengi-tools> /nix/store/5azs3s108vr4vk5zvmfhnrq51r2azbif-libxcb-1.17.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/c8x2mzg8fb998dzkx7l5039bx7ws9i95-libxcb-1.17.0
vengi-tools> /nix/store/c8x2mzg8fb998dzkx7l5039bx7ws9i95-libxcb-1.17.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/1cb103bp35xb92y88n6b31h4jkka2yvh-libX11-1.8.10
vengi-tools> /nix/store/1cb103bp35xb92y88n6b31h4jkka2yvh-libX11-1.8.10 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ylwmmawwhrkg6yz09j93m3lli5d6nhx3-SDL2-2.30.5
vengi-tools> /nix/store/ylwmmawwhrkg6yz09j93m3lli5d6nhx3-SDL2-2.30.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/srqj87y3n91fgp2vjvj51gcddjzk1k08-SDL2_mixer-2.8.0-dev
vengi-tools> /nix/store/srqj87y3n91fgp2vjvj51gcddjzk1k08-SDL2_mixer-2.8.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/0waywzlnixg1dlmzzqp2mns1nh17xdba-flac-1.4.3-dev
vengi-tools> /nix/store/0waywzlnixg1dlmzzqp2mns1nh17xdba-flac-1.4.3-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/csp397ih1ips1jz2cchf2wgb1cx6yxw0-flac-1.4.3-bin
vengi-tools> /nix/store/csp397ih1ips1jz2cchf2wgb1cx6yxw0-flac-1.4.3-bin already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/i4vx2rz7nhpvgs7kqnb0ar166fl2abvj-flac-1.4.3
vengi-tools> /nix/store/i4vx2rz7nhpvgs7kqnb0ar166fl2abvj-flac-1.4.3 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/w76wm3zsc31iajzk4kjgssphisz3z7c3-fluidsynth-2.3.5-dev
vengi-tools> /nix/store/w76wm3zsc31iajzk4kjgssphisz3z7c3-fluidsynth-2.3.5-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/kh786jqz3nzp6nzx73bpff6fc9w25pfh-fluidsynth-2.3.5
vengi-tools> /nix/store/kh786jqz3nzp6nzx73bpff6fc9w25pfh-fluidsynth-2.3.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/k7gxinpd2xbff8qhrj55jvpfq1b9z4pq-libmodplug-0.8.9.0-dev
vengi-tools> /nix/store/k7gxinpd2xbff8qhrj55jvpfq1b9z4pq-libmodplug-0.8.9.0-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9smnhws20aqm9xkgf9x8f0grn3gab0f0-libmodplug-0.8.9.0
vengi-tools> /nix/store/9smnhws20aqm9xkgf9x8f0grn3gab0f0-libmodplug-0.8.9.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev
vengi-tools> /nix/store/ky7szi7hij1p8p1gk5ykdy5rfqvrpxv2-libogg-1.3.5-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/f5ynvqvl9wrc9ql47yrlm2c54qszqdb2-libogg-1.3.5
vengi-tools> /nix/store/f5ynvqvl9wrc9ql47yrlm2c54qszqdb2-libogg-1.3.5 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/1ra8zp7q03p7axk370m1nfyaqlm86qm5-libvorbis-1.3.7-dev
vengi-tools> /nix/store/1ra8zp7q03p7axk370m1nfyaqlm86qm5-libvorbis-1.3.7-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/bqwnvlk0ybkzdl8456xdiq54b5mki445-libvorbis-1.3.7
vengi-tools> /nix/store/bqwnvlk0ybkzdl8456xdiq54b5mki445-libvorbis-1.3.7 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qwh7xsccihic6wvaadjsx5z3vbfn0kjy-mpg123-1.32.6-dev
vengi-tools> /nix/store/qwh7xsccihic6wvaadjsx5z3vbfn0kjy-mpg123-1.32.6-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/kzy3s9288j2i1698157zyy96qx5vibry-mpg123-1.32.6
vengi-tools> /nix/store/kzy3s9288j2i1698157zyy96qx5vibry-mpg123-1.32.6 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/jk0nj18qw0pmk827hk9g0qzpcxic4d7h-opusfile-0.12-dev
vengi-tools> /nix/store/jk0nj18qw0pmk827hk9g0qzpcxic4d7h-opusfile-0.12-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/az44bg5p0sf77q3di1ggw44ag9r80kfp-libopus-1.5.2-dev
vengi-tools> /nix/store/az44bg5p0sf77q3di1ggw44ag9r80kfp-libopus-1.5.2-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/5v5j6i11s0xcfbvqqppipww8bq76csin-libopus-1.5.2
vengi-tools> /nix/store/5v5j6i11s0xcfbvqqppipww8bq76csin-libopus-1.5.2 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/73q80cfk3qh90isbapf7s83d7kz9q2hk-opusfile-0.12
vengi-tools> /nix/store/73q80cfk3qh90isbapf7s83d7kz9q2hk-opusfile-0.12 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/yhknz1blfzx3vy2rik67b777xk7px823-smpeg2-unstable-2022-05-26-dev
vengi-tools> /nix/store/yhknz1blfzx3vy2rik67b777xk7px823-smpeg2-unstable-2022-05-26-dev already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/hvq2m3qy6cdhd6kw7hy0sz18ifvx50ma-smpeg2-unstable-2022-05-26
vengi-tools> /nix/store/hvq2m3qy6cdhd6kw7hy0sz18ifvx50ma-smpeg2-unstable-2022-05-26 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/q8aif3xv677w2bjqriz3dzlzpwk2q9c2-timidity-2.15.0
vengi-tools> /nix/store/q8aif3xv677w2bjqriz3dzlzpwk2q9c2-timidity-2.15.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/yc3qg7kv93vb2cj5awfbrzfmdp74j9wj-SDL2_mixer-2.8.0
vengi-tools> /nix/store/yc3qg7kv93vb2cj5awfbrzfmdp74j9wj-SDL2_mixer-2.8.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/0kp8cy09k246pywyg9471mi20531kkx9-apple-framework-Carbon-11.0.0
vengi-tools> /nix/store/0kp8cy09k246pywyg9471mi20531kkx9-apple-framework-Carbon-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0
vengi-tools> /nix/store/rn0mmabk5mljpbh03gvws3vayng8lwrg-apple-framework-ApplicationServices-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/nfvkz6dnkz825ijq3k1y5pvqb8rj8bim-apple-framework-ColorSync-11.0.0
vengi-tools> /nix/store/nfvkz6dnkz825ijq3k1y5pvqb8rj8bim-apple-framework-ColorSync-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0
vengi-tools> /nix/store/6svh2dnk8qnzb01brqz2nyw564z02s8n-apple-framework-CoreFoundation-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0
vengi-tools> /nix/store/spy6ndfbdhzw1a7kcmh7i28nfbgplcrs-libobjc-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0
vengi-tools> /nix/store/600xd8z3n7wdfi3lz8sgn6q3yqj26mc1-apple-framework-CoreGraphics-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0
vengi-tools> /nix/store/zhdrx017l4bv3y1kbzdjv22grc1lhzlk-apple-framework-IOKit-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0
vengi-tools> /nix/store/qrqby00fmw8cs3zr569gxmnjj6z0qrk7-apple-framework-SystemConfiguration-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0
vengi-tools> /nix/store/1kfd4fm8bnpz921xiwwd33ygs55xpff4-apple-framework-Security-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/hpxlcc5q3m67022rkgr91zg7v5xqhr6s-apple-lib-libDER
vengi-tools> /nix/store/hpxlcc5q3m67022rkgr91zg7v5xqhr6s-apple-lib-libDER already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> /nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/7wy71bzdhj2cl4v2wbmcb0bll4vmwazg-apple-framework-CFNetwork-11.0.0
vengi-tools> /nix/store/7wy71bzdhj2cl4v2wbmcb0bll4vmwazg-apple-framework-CFNetwork-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/0r2i1b84m2ab79pj92f77k66va213gqb-apple-framework-CoreAudio-11.0.0
vengi-tools> /nix/store/0r2i1b84m2ab79pj92f77k66va213gqb-apple-framework-CoreAudio-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/cly23c6q2mw36s2icanq0xs9sha5ai5c-apple-framework-CoreAudioTypes-11.0.0
vengi-tools> /nix/store/cly23c6q2mw36s2icanq0xs9sha5ai5c-apple-framework-CoreAudioTypes-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/js33ymxj6i4abx729iqdqmq8wypr9x2n-apple-framework-DiskArbitration-11.0.0
vengi-tools> /nix/store/js33ymxj6i4abx729iqdqmq8wypr9x2n-apple-framework-DiskArbitration-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/zlm2lwkpvllp1lnx6cgynhnj1vil9r2c-apple-framework-NetFS-11.0.0
vengi-tools> /nix/store/zlm2lwkpvllp1lnx6cgynhnj1vil9r2c-apple-framework-NetFS-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/9jklh2zmy9da8q7sbaypijh50mwlqavp-apple-framework-ServiceManagement-11.0.0
vengi-tools> /nix/store/9jklh2zmy9da8q7sbaypijh50mwlqavp-apple-framework-ServiceManagement-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/97sx5m5b50dzx6mrzy0i2gqf3h6qm0kx-apple-framework-CoreText-11.0.0
vengi-tools> /nix/store/97sx5m5b50dzx6mrzy0i2gqf3h6qm0kx-apple-framework-CoreText-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0
vengi-tools> /nix/store/qk6z7s2gaamf8m4b4gq0ayb4v7pwgqid-apple-framework-ImageIO-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/p7yxi7jwfyjm0ap3sgyz59xaf84xa0sv-apple-framework-Combine-11.0.0
vengi-tools> /nix/store/p7yxi7jwfyjm0ap3sgyz59xaf84xa0sv-apple-framework-Combine-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/4ks45iqxy25z42r9nxaijy1wkyz03nfv-apple-framework-QuartzCore-11.0.0
vengi-tools> /nix/store/4ks45iqxy25z42r9nxaijy1wkyz03nfv-apple-framework-QuartzCore-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/08zk8ys7d9w8bgjmqhi782yzks1c5gn2-apple-framework-CoreImage-11.0.0
vengi-tools> /nix/store/08zk8ys7d9w8bgjmqhi782yzks1c5gn2-apple-framework-CoreImage-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0
vengi-tools> /nix/store/h3brfv7zn4n1caj9sgcpx3hxkljw6pfh-apple-framework-CoreVideo-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0
vengi-tools> /nix/store/ya71xfc4hc71gsi5dbzygw2rnbqbm21k-apple-framework-IOSurface-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0
vengi-tools> /nix/store/rk968s80ccsj8g3hcrpl8nh8lm41ya6b-apple-framework-Metal-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0
vengi-tools> /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0 already parsed
vengi-tools> _addToLuaPath called for dir /nix/store/qmfs5aflhl12cy5d2vgkpl59qn648xky-apple-framework-OpenCL-11.0.0
vengi-tools> /nix/store/qmfs5aflhl12cy5d2vgkpl59qn648xky-apple-framework-OpenCL-11.0.0 already parsed
vengi-tools> install: skipping file '/dev/fd/63', as it was replaced while being copied
vengi-tools> Running phase: unpackPhase
vengi-tools> install: skipping file '/dev/fd/63', as it was replaced while being copied
vengi-tools> unpacking source archive /nix/store/a32zgzh02zjh4sqd3il6i3j46zzc3rlc-source
vengi-tools> source root is source
vengi-tools> Running phase: patchPhase
vengi-tools> install: skipping file '/dev/fd/63', as it was replaced while being copied
vengi-tools> Running phase: configurePhase
vengi-tools> install: skipping file '/dev/fd/63', as it was replaced while being copied
vengi-tools> fixing cmake files...
vengi-tools> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/share/doc/vengi-tools -DCMAKE_INSTALL_INFODIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/include -DCMAKE_INSTALL_SBINDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/strip -DCMAKE_RANLIB=/nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/i1ak9fjq1m7xr1ig4wzwrw0g0k725i75-vengi-tools-0.0.33 -DCORESERVICES_LIB=/nix/store/9rykh5z6dq086qm8ibm57y7832pjapnd-apple-framework-CoreServices-11.0.0
vengi-tools> -- The C compiler identification is Clang 16.0.6
vengi-tools> -- The CXX compiler identification is Clang 16.0.6
vengi-tools> -- Detecting C compiler ABI info
vengi-tools> -- Detecting C compiler ABI info - done
vengi-tools> -- Check for working C compiler: /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/clang - skipped
vengi-tools> -- Detecting C compile features
vengi-tools> -- Detecting C compile features - done
vengi-tools> -- Detecting CXX compiler ABI info
vengi-tools> -- Detecting CXX compiler ABI info - done
vengi-tools> -- Check for working CXX compiler: /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/clang++ - skipped
vengi-tools> -- Detecting CXX compile features
vengi-tools> -- Detecting CXX compile features - done
vengi-tools> -- IPO / LTO not supported: <Change Dir: '/tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin'
vengi-tools> Run Build Command(s): /nix/store/xr9gr2k9wsmpgwgydxjnajgyf9dqy5p9-ninja-1.12.1/bin/ninja -v
vengi-tools> [1/4] /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/clang++   -flto=thin -MD -MT CMakeFiles/boo.dir/main.cpp.o -MF CMakeFiles/boo.dir/main.cpp.o.d -o CMakeFiles/boo.dir/main.cpp.o -c /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build/CMakeFiles/_CMakeLTOTest-CXX/src/main.cpp
vengi-tools> [2/4] /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/clang++   -flto=thin -MD -MT CMakeFiles/foo.dir/foo.cpp.o -MF CMakeFiles/foo.dir/foo.cpp.o.d -o CMakeFiles/foo.dir/foo.cpp.o -c /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build/CMakeFiles/_CMakeLTOTest-CXX/src/foo.cpp
vengi-tools> [3/4] : && /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6/bin/cmake -E rm -f libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND" libfoo.a && /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6/bin/cmake -E touch libfoo.a && :
vengi-tools> FAILED: libfoo.a
vengi-tools> : && /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6/bin/cmake -E rm -f libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND" libfoo.a && /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6/bin/cmake -E touch libfoo.a && :
vengi-tools> /bin/sh: CMAKE_CXX_COMPILER_AR-NOTFOUND: command not found
vengi-tools> ninja: build stopped: subcommand failed.
vengi-tools> >
vengi-tools> -- The OBJC compiler identification is Clang 16.0.6
vengi-tools> -- Detecting OBJC compiler ABI info
vengi-tools> -- Detecting OBJC compiler ABI info - done
vengi-tools> -- Check for working OBJC compiler: /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/clang - skipped
vengi-tools> -- The OBJCXX compiler identification is Clang 16.0.6
vengi-tools> -- Detecting OBJCXX compiler ABI info
vengi-tools> -- Detecting OBJCXX compiler ABI info - done
vengi-tools> -- Check for working OBJCXX compiler: /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/clang++ - skipped
vengi-tools> -- No debugger (gdb or lldb) was found
vengi-tools> -- Could NOT find GTest (missing: GTEST_LIBRARY GTEST_INCLUDE_DIR GTEST_MAIN_LIBRARY)
vengi-tools> -- Performing Test C_NO_SIGN_COMPARE
vengi-tools> -- Performing Test C_NO_SIGN_COMPARE - Success
vengi-tools> -- Checking for module 'backward'
vengi-tools> --   No package 'backward' found
vengi-tools> -- Could NOT find backward (missing: BACKWARD_LIBRARIES)
vengi-tools> -- Use the bundled lib backward
vengi-tools> -- Could NOT find libdw (missing: LIBDW_LIBRARY LIBDW_INCLUDE_DIR)
vengi-tools> -- Found libbfd: /nix/store/3ks3lj5rkr96726z9j9v4wp9jr4ikl7w-binutils-2.42-lib/lib/libbfd.dylib
vengi-tools> -- Could NOT find libdwarf (missing: LIBDWARF_INCLUDE_DIR LIBELF_LIBRARY LIBELF_INCLUDE_DIR)
vengi-tools> -- BACKWARD_HAS_UNWIND=1
vengi-tools> -- BACKWARD_HAS_BACKTRACE=0
vengi-tools> -- BACKWARD_HAS_BACKTRACE_SYMBOL=0
vengi-tools> -- BACKWARD_HAS_DW=0
vengi-tools> -- BACKWARD_HAS_BFD=1
vengi-tools> -- BACKWARD_HAS_DWARF=0
vengi-tools> -- Checking for module 'benchmark'
vengi-tools> --   No package 'benchmark' found
vengi-tools> -- Could NOT find benchmark (missing: BENCHMARK_INCLUDE_DIRS BENCHMARK_LIBRARIES)
vengi-tools> -- Use the bundled lib benchmark
vengi-tools> -- Checking for module 'glm'
vengi-tools> --   Found glm, version 1.0.1
vengi-tools> -- Could NOT find glm (missing: GLM_INCLUDE_DIRS)
vengi-tools> -- Could NOT find glm (missing: GLM_INCLUDE_DIRS)
vengi-tools> -- Use the bundled lib glm
vengi-tools> -- Checking for module 'lua54'
vengi-tools> --   Found lua54, version 5.4.6
vengi-tools> -- Found lua54: /nix/store/g1rcgh205j47df3v31wdjf9gnz3cwvqw-lua-5.4.6/include
vengi-tools> -- Found system wide package lua54
vengi-tools> -- lua54: LUA54_INCLUDE_DIRS: /nix/store/g1rcgh205j47df3v31wdjf9gnz3cwvqw-lua-5.4.6/include
vengi-tools> -- lua54: LUA54_LIBRARIES: /nix/store/g1rcgh205j47df3v31wdjf9gnz3cwvqw-lua-5.4.6/lib/liblua.dylib
vengi-tools> -- luac version 5.4.6 found
vengi-tools> -- /nix/store/g1rcgh205j47df3v31wdjf9gnz3cwvqw-lua-5.4.6/bin/luac found
vengi-tools> -- Checking for module 'lzfse'
vengi-tools> --   No package 'lzfse' found
vengi-tools> -- Found lzfse: /nix/store/95vb4xpy0xr6vvcw2572qki1mi241lss-lzfse-1.0/include
vengi-tools> -- Found system wide package lzfse
vengi-tools> -- lzfse: LZFSE_INCLUDE_DIRS: /nix/store/95vb4xpy0xr6vvcw2572qki1mi241lss-lzfse-1.0/include
vengi-tools> -- lzfse: LZFSE_LIBRARIES: /nix/store/95vb4xpy0xr6vvcw2572qki1mi241lss-lzfse-1.0/lib/liblzfse.dylib
vengi-tools> -- Use the bundled lib gtest
vengi-tools> -- Found PkgConfig: /nix/store/j6m8g36w0im5jbzi506lfyr739xl9pc3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
vengi-tools> -- Checking for module 'sdl2'
vengi-tools> --   Found sdl2, version 2.30.5
vengi-tools> -- SDL system wide installation found
vengi-tools> -- Checking for module 'simplecpp'
vengi-tools> --   No package 'simplecpp' found
vengi-tools> -- Could NOT find simplecpp (missing: SIMPLECPP_INCLUDE_DIRS SIMPLECPP_LIBRARIES)
vengi-tools> -- Use the bundled lib simplecpp
vengi-tools> -- Performing Test COMPILER_SUPPORTS_WDOCUMENTATION
vengi-tools> -- Performing Test COMPILER_SUPPORTS_WDOCUMENTATION - Success
vengi-tools> -- Building with tracy disabled
vengi-tools> -- Found CURL: /nix/store/r5k1h1777nq0l8hhbb5w6nklj1br5yxb-curl-8.9.0/lib/libcurl.dylib (found version "8.9.0")
vengi-tools> -- Found libcurl
vengi-tools> -- Found JPEG: /nix/store/jm1n7lhmlgjxlzjiah20dyw6j8wr6ffh-libjpeg-turbo-3.0.3/lib/libjpeg.dylib (found version "62")
vengi-tools> -- Found OpenGL: /nix/store/n6ifa7wdn9kml68q45ilrbi0yang50ya-apple-framework-OpenGL-11.0.0/Library/Frameworks/OpenGL.framework
vengi-tools> -- Found Freetype: /nix/store/71anh1b64ln19xgbsmdhvhzjlj5qpi2a-freetype-2.13.2/lib/libfreetype.dylib (found version "2.13.2")
vengi-tools> -- Installation for voxedit with vengi-voxedit and Voxel Editor
vengi-tools> -- Installation for voxconvert with vengi-voxconvert and Command line voxel tool
vengi-tools> -- Installation for voxconvertui with vengi-voxconvertui and UI voxel tool
vengi-tools> -- Installation for thumbnailer with vengi-thumbnailer and Command line voxel thumbnailer
vengi-tools> -- Generate engine-config.h in /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build
vengi-tools> -- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
vengi-tools> -- Configuring done (14.1s)
vengi-tools> -- Generating done (0.9s)
vengi-tools> CMake Warning:
vengi-tools>   Manually-specified variables were not used by the project:
vengi-tools>     BUILD_TESTING
vengi-tools>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
vengi-tools>     CMAKE_POLICY_DEFAULT_CMP0025
vengi-tools>     CORESERVICES_LIB
vengi-tools>
vengi-tools> -- Build files have been written to: /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build
vengi-tools> cmake: enabled parallel building
vengi-tools> cmake: enabled parallel installing
vengi-tools> Running phase: buildPhase
vengi-tools> install: skipping file '/dev/fd/63', as it was replaced while being copied
vengi-tools> build flags: -j8
vengi-tools> [1/914] Building CXX object contrib/libs/glm/CMakeFiles/glm.dir/dummy.cpp.o
vengi-tools> [2/914] Linking CXX static library Release/lib/libglm.a
vengi-tools> /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ranlib: file: Release/lib/libglm.a(dummy.cpp.o) has no symbols
vengi-tools> warning: /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ranlib: archive library: Release/lib/libglm.a the table of contents is empty (no object file members in the library define global symbols)
vengi-tools> [3/914] Building C object src/modules/io/CMakeFiles/io.dir/cmake_pch.h.pch
vengi-tools> [4/914] Building CXX object src/modules/core/CMakeFiles/core.dir/cmake_pch.hxx.pch
vengi-tools> [5/914] Building CXX object src/modules/http/CMakeFiles/http.dir/cmake_pch.hxx.pch
vengi-tools> [6/914] Building CXX object src/modules/command/CMakeFiles/command.dir/cmake_pch.hxx.pch
vengi-tools> [7/914] Building CXX object src/modules/math/CMakeFiles/math.dir/cmake_pch.hxx.pch
vengi-tools> [8/914] Building CXX object src/modules/io/CMakeFiles/io.dir/cmake_pch.hxx.pch
vengi-tools> [9/914] Building CXX object src/modules/core/CMakeFiles/core.dir/collection/Map.cpp.o
vengi-tools> [10/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/Lock.cpp.o
vengi-tools> [11/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/ConditionVariable.cpp.o
vengi-tools> [12/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/Atomic.cpp.o
vengi-tools> [13/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/Concurrency.cpp.o
vengi-tools> [14/914] Building CXX object src/modules/util/CMakeFiles/util.dir/cmake_pch.hxx.pch
vengi-tools> [15/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/Semaphore.cpp.o
vengi-tools> [16/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/ReadWriteLock.cpp.o
vengi-tools> [17/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/Thread.cpp.o
vengi-tools> [18/914] Building CXX object src/modules/core/CMakeFiles/core.dir/CMYK.cpp.o
vengi-tools> [19/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Common.cpp.o
vengi-tools> [20/914] Building CXX object src/modules/core/CMakeFiles/core.dir/BindingContext.cpp.o
vengi-tools> [21/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Log.cpp.o
vengi-tools> [22/914] Building CXX object src/modules/core/CMakeFiles/core.dir/MD5.cpp.o
vengi-tools> [23/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Process.cpp.o
vengi-tools> [24/914] Building CXX object contrib/libs/backward/CMakeFiles/backward.dir/backward.cpp.o
vengi-tools> [25/914] Linking CXX static library Release/lib/libbackward.a
vengi-tools> /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ranlib: file: Release/lib/libbackward.a(backward.cpp.o) has no symbols
vengi-tools> warning: /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ranlib: archive library: Release/lib/libbackward.a the table of contents is empty (no object file members in the library define global symbols)
vengi-tools> [26/914] Building CXX object src/modules/core/CMakeFiles/core.dir/String.cpp.o
vengi-tools> [27/914] Building CXX object src/modules/core/CMakeFiles/core.dir/concurrent/ThreadPool.cpp.o
vengi-tools> [28/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Hash.cpp.o
vengi-tools> [29/914] Building CXX object src/modules/core/CMakeFiles/core.dir/GLM.cpp.o
vengi-tools> [30/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Tokenizer.cpp.o
vengi-tools> [31/914] Building CXX object src/modules/core/CMakeFiles/core.dir/UTF8.cpp.o
vengi-tools> [32/914] Building CXX object src/modules/core/CMakeFiles/core.dir/RGBA.cpp.o
vengi-tools> [33/914] Building CXX object src/modules/io/CMakeFiles/io.dir/Archive.cpp.o
vengi-tools> [34/914] Building CXX object src/modules/io/CMakeFiles/io.dir/Base64.cpp.o
vengi-tools> [35/914] Building CXX object src/modules/io/CMakeFiles/io.dir/Base64ReadStream.cpp.o
vengi-tools> [36/914] Building C object src/modules/io/CMakeFiles/io.dir/external/miniz.c.o
vengi-tools> [37/914] Building CXX object src/modules/io/CMakeFiles/io.dir/Base64WriteStream.cpp.o
vengi-tools> [38/914] Building CXX object src/modules/io/CMakeFiles/io.dir/BufferedReadWriteStream.cpp.o
vengi-tools> [39/914] Building CXX object src/modules/core/CMakeFiles/core.dir/StringUtil.cpp.o
vengi-tools> [40/914] Building CXX object src/modules/io/CMakeFiles/io.dir/FileStream.cpp.o
vengi-tools> [41/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Trace.cpp.o
vengi-tools> [42/914] Building CXX object src/modules/io/CMakeFiles/io.dir/File.cpp.o
vengi-tools> [43/914] Building CXX object src/modules/core/CMakeFiles/core.dir/TimeProvider.cpp.o
vengi-tools> [44/914] Building CXX object src/modules/io/CMakeFiles/io.dir/LZFSEReadStream.cpp.o
vengi-tools> [45/914] Building CXX object src/modules/io/CMakeFiles/io.dir/FilesystemArchive.cpp.o
vengi-tools> [46/914] Building CXX object src/modules/io/CMakeFiles/io.dir/MemoryReadStream.cpp.o
vengi-tools> [47/914] Building CXX object src/modules/io/CMakeFiles/io.dir/MemoryArchive.cpp.o
vengi-tools> [48/914] Building CXX object src/modules/io/CMakeFiles/io.dir/StringStream.cpp.o
vengi-tools> [49/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Color.cpp.o
vengi-tools> [50/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Assert.cpp.o
vengi-tools> [51/914] Building CXX object src/modules/core/CMakeFiles/core.dir/Var.cpp.o
vengi-tools> [52/914] Linking CXX static library Release/lib/libcore.a
vengi-tools> [53/914] Building CXX object src/modules/io/CMakeFiles/io.dir/system/Null.cpp.o
vengi-tools> [54/914] Building CXX object src/modules/io/CMakeFiles/io.dir/ZipReadStream.cpp.o
vengi-tools> [55/914] Building CXX object src/modules/io/CMakeFiles/io.dir/ZipWriteStream.cpp.o
vengi-tools> [56/914] Building CXX object src/modules/io/CMakeFiles/io.dir/system/Windows.cpp.o
vengi-tools> [57/914] Building CXX object src/modules/io/CMakeFiles/io.dir/ZipArchive.cpp.o
vengi-tools> [58/914] Building CXX object src/modules/io/CMakeFiles/io.dir/Filesystem.cpp.o
vengi-tools> [59/914] Building CXX object src/modules/io/CMakeFiles/io.dir/FormatDescription.cpp.o
vengi-tools> [60/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Axis.cpp.o
vengi-tools> [61/914] Building CXX object src/modules/command/CMakeFiles/command.dir/CommandCompleter.cpp.o
vengi-tools> [62/914] Building CXX object src/modules/io/CMakeFiles/io.dir/Stream.cpp.o
vengi-tools> [63/914] Building CXX object src/modules/io/CMakeFiles/io.dir/system/Unix.cpp.o
vengi-tools> [64/914] Linking CXX static library Release/lib/libio.a
vengi-tools> /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ranlib: file: Release/lib/libio.a(Null.cpp.o) has no symbols
vengi-tools> /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/ranlib: file: Release/lib/libio.a(Windows.cpp.o) has no symbols
vengi-tools> [65/914] Building CXX object src/modules/command/CMakeFiles/command.dir/ActionButton.cpp.o
vengi-tools> [66/914] Building CXX object src/modules/command/CMakeFiles/command.dir/CommandHandler.cpp.o
vengi-tools> [67/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Functions.cpp.o
vengi-tools> [68/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Octree.cpp.o
vengi-tools> [69/914] Building CXX object src/modules/http/CMakeFiles/http.dir/HttpCacheStream.cpp.o
vengi-tools> [70/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Plane.cpp.o
vengi-tools> [71/914] Building CXX object src/modules/http/CMakeFiles/http.dir/Http.cpp.o
vengi-tools> [72/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Random.cpp.o
vengi-tools> [73/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Frustum.cpp.o
vengi-tools> [74/914] Building CXX object src/modules/http/CMakeFiles/http.dir/Request.cpp.o
vengi-tools> [75/914] Building C object contrib/libs/stb_image/CMakeFiles/stb_image.dir/wfETC.c.o
vengi-tools> [76/914] Building C object contrib/libs/stb_image/CMakeFiles/stb_image.dir/image_DXT.c.o
vengi-tools> [77/914] Building CXX object src/modules/command/CMakeFiles/command.dir/Command.cpp.o
vengi-tools> [78/914] Building C object contrib/libs/stb_image/CMakeFiles/stb_image.dir/image_helper.c.o
vengi-tools> [79/914] Building CXX object src/modules/util/CMakeFiles/util.dir/BufferUtil.cpp.o
vengi-tools> [80/914] Linking CXX static library Release/lib/libcommand.a
vengi-tools> [81/914] Building CXX object src/modules/util/CMakeFiles/util.dir/IncludeUtil.cpp.o
vengi-tools> [82/914] Building CXX object src/modules/util/CMakeFiles/util.dir/IniParser.cpp.o
vengi-tools> [83/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Tri.cpp.o
vengi-tools> [84/914] Building CXX object src/modules/math/CMakeFiles/math.dir/Math.cpp.o
vengi-tools> [85/914] Linking CXX static library Release/lib/libmath.a
vengi-tools> [86/914] Linking CXX static library Release/lib/libhttp.a
vengi-tools> [87/914] Building CXX object src/modules/util/CMakeFiles/util.dir/KeybindingParser.cpp.o
vengi-tools> [88/914] Building CXX object src/modules/util/CMakeFiles/util.dir/TextProcessor.cpp.o
vengi-tools> [89/914] Building CXX object src/modules/image/CMakeFiles/image.dir/cmake_pch.hxx.pch
vengi-tools> [90/914] Building CXX object src/modules/util/CMakeFiles/util.dir/Movement.cpp.o
vengi-tools> [91/914] Building CXX object src/modules/util/CMakeFiles/util.dir/Console.cpp.o
vengi-tools> [92/914] Building CXX object src/modules/image/CMakeFiles/image.dir/external/jo_mpeg.cpp.o
vengi-tools> [93/914] Building OBJC object src/modules/app/CMakeFiles/app.dir/cmake_pch.objc.h.pch
vengi-tools> [94/914] Building CXX object src/modules/image/CMakeFiles/image.dir/AVI.cpp.o
vengi-tools> [95/914] Building CXX object src/modules/util/CMakeFiles/util.dir/KeybindingHandler.cpp.o
vengi-tools> [96/914] Building CXX object src/modules/metric/CMakeFiles/metric.dir/cmake_pch.hxx.pch
vengi-tools> [97/914] Building CXX object src/modules/app/CMakeFiles/app.dir/cmake_pch.hxx.pch
vengi-tools> [98/914] Building OBJC object src/modules/video/CMakeFiles/video.dir/cmake_pch.objc.h.pch
vengi-tools> [99/914] Building CXX object src/modules/metric/CMakeFiles/metric.dir/Metric.cpp.o
vengi-tools> [100/914] Building C object src/modules/video/CMakeFiles/video.dir/cmake_pch.h.pch
vengi-tools> [101/914] Building CXX object src/modules/metric/CMakeFiles/metric.dir/HTTPMetricSender.cpp.o
vengi-tools> [102/914] Building CXX object src/modules/video/CMakeFiles/video.dir/cmake_pch.hxx.pch
vengi-tools> [103/914] Building CXX object src/modules/metric/CMakeFiles/metric.dir/UDPMetricSender.cpp.o
vengi-tools> [104/914] Building C object contrib/libs/stb_image/CMakeFiles/stb_image.dir/stb_image_resize2.c.o
vengi-tools> [105/914] Linking C static library Release/lib/libstb_image.a
vengi-tools> [106/914] Building CXX object src/modules/app/CMakeFiles/app.dir/CommandlineApp.cpp.o
vengi-tools> [107/914] Building CXX object src/modules/image/CMakeFiles/image.dir/CaptureTool.cpp.o
vengi-tools> [108/914] Building CXX object src/modules/app/CMakeFiles/app.dir/i18n/Dictionary.cpp.o
vengi-tools> [109/914] Building CXX object src/modules/app/CMakeFiles/app.dir/i18n/DictionaryManager.cpp.o
vengi-tools> [110/914] Building CXX object src/modules/app/CMakeFiles/app.dir/i18n/Iconv.cpp.o
vengi-tools> [111/914] Building CXX object src/modules/metric/CMakeFiles/metric.dir/MetricFacade.cpp.o
vengi-tools> [112/914] Building CXX object src/modules/app/CMakeFiles/app.dir/i18n/PluralForms.cpp.o
vengi-tools> [113/914] Building CXX object src/modules/app/CMakeFiles/app.dir/i18n/Language.cpp.o
vengi-tools> [114/914] Building CXX object src/modules/app/CMakeFiles/app.dir/i18n/findlocale.cpp.o
vengi-tools> [115/914] Building CXX object src/modules/app/CMakeFiles/app.dir/i18n/POParser.cpp.o
vengi-tools> [116/914] Building CXX object src/modules/util/CMakeFiles/util.dir/VersionCheck.cpp.o
vengi-tools> [117/914] Linking CXX static library Release/lib/libutil.a
vengi-tools> [118/914] Building CXX object src/modules/video/CMakeFiles/video.dir/DriverHints.cpp.o
vengi-tools> [119/914] Building OBJC object src/modules/app/CMakeFiles/app.dir/AppDocument.m.o
vengi-tools> FAILED: src/modules/app/CMakeFiles/app.dir/AppDocument.m.o
vengi-tools> /nix/store/1rbrz05xdw30l39jbnx0qrmip6dqr952-clang-wrapper-16.0.6/bin/clang -DBACKWARD_HAS_BACKTRACE=0 -DBACKWARD_HAS_BACKTRACE_SYMBOL=0 -DBACKWARD_HAS_BFD=1 -DBACKWARD_HAS_DW=0 -DBACKWARD_HAS_DWARF=0 -DBACKWARD_HAS_UNWIND=1 -DGLM_FORCE_ALIGNED_GENTYPES -DGLM_FORCE_CXX14 -I/tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build -I/tmp/nix-build-vengi-tools-0.0.33.drv-0/source/src/modules/video/shaders -I/tmp/nix-build-vengi-tools-0.0.33.drv-0/source/src/modules -I/nix/store/j2x92vzqq0n27y109mg3cf1hvsw3adm9-SDL2-2.30.5-dev/include/SDL2 -I/tmp/nix-build-vengi-tools-0.0.33.drv-0/source/contrib/libs/glm -I/tmp/nix-build-vengi-tools-0.0.33.drv-0/source/contrib/libs/backward -I/tmp/nix-build-vengi-tools-0.0.33.drv-0/source/contrib/libs/backward/. -x objective-c -O3 -DNDEBUG -std=gnu17 -mmacosx-version-min=10.15 -fPIC -Winvalid-pch -Xclang -include-pch -Xclang /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build/src/modules/app/CMakeFiles/app.dir/cmake_pch.objc.h.pch -Xclang -include -Xclang /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/build/src/modules/app/CMakeFiles/app.dir/cmake_pch.objc.h -MD -MT src/modules/app/CMakeFiles/app.dir/AppDocument.m.o -MF src/modules/app/CMakeFiles/app.dir/AppDocument.m.o.d -o src/modules/app/CMakeFiles/app.dir/AppDocument.m.o -c /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/src/modules/app/AppDocument.m
vengi-tools> In file included from /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/src/modules/app/AppDocument.m:1:
vengi-tools> In file included from /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:8:
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:522:55: error: function definition declared 'typedef'
vengi-tools> typedef NS_CLOSED_ENUM(NSInteger, NSComparisonResult) {
vengi-tools>                                                       ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:523:5: error: use of undeclared identifier 'NSOrderedAscending'
vengi-tools>     NSOrderedAscending = -1L,
vengi-tools>     ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:524:5: error: use of undeclared identifier 'NSOrderedSame'
vengi-tools>     NSOrderedSame,
vengi-tools>     ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:525:5: error: use of undeclared identifier 'NSOrderedDescending'
vengi-tools>     NSOrderedDescending
vengi-tools>     ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:529:30: error: block pointer to non-function type is invalid
vengi-tools> typedef NSComparisonResult (^NSComparator)(id obj1, id obj2);
vengi-tools>                              ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:529:29: error: nullability specifier '_Nonnull' cannot be applied to non-pointer type 'int'
vengi-tools> typedef NSComparisonResult (^NSComparator)(id obj1, id obj2);
vengi-tools>                             ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h:529:28: error: function cannot return function type 'int (id _Nonnull, id _Nonnull)'
vengi-tools> typedef NSComparisonResult (^NSComparator)(id obj1, id obj2);
vengi-tools>                            ^
vengi-tools> In file included from /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/src/modules/app/AppDocument.m:1:
vengi-tools> In file included from /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:10:
vengi-tools> In file included from /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:7:
vengi-tools> In file included from /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSRange.h:5:
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSValue.h:78:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
vengi-tools> - (NSComparisonResult)compare:(NSNumber *)otherNumber;
vengi-tools> ^
vengi-tools> In file included from /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/src/modules/app/AppDocument.m:1:
vengi-tools> In file included from /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:10:
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:75:54: error: expected a type
vengi-tools> - (NSArray<ObjectType> *)sortedArrayUsingComparator:(NSComparator NS_NOESCAPE)cmptr API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
vengi-tools>                                                      ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:76:86: error: expected a type
vengi-tools> - (NSArray<ObjectType> *)sortedArrayWithOptions:(NSSortOptions)opts usingComparator:(NSComparator NS_NOESCAPE)cmptr API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
vengi-tools>                                                                                      ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:84:126: error: expected a type
vengi-tools> - (NSUInteger)indexOfObject:(ObjectType)obj inSortedRange:(NSRange)r options:(NSBinarySearchingOptions)opts usingComparator:(NSComparator NS_NOESCAPE)cmp API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0)); // binary search
vengi-tools>                                                                                                                              ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:178:30: error: expected a type
vengi-tools> - (void)sortUsingComparator:(NSComparator NS_NOESCAPE)cmptr API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
vengi-tools>                              ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSArray.h:179:62: error: expected a type
vengi-tools> - (void)sortWithOptions:(NSSortOptions)opts usingComparator:(NSComparator NS_NOESCAPE)cmptr API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
vengi-tools>                                                              ^
vengi-tools> In file included from /tmp/nix-build-vengi-tools-0.0.33.drv-0/source/src/modules/app/AppDocument.m:1:
vengi-tools> In file included from /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:12:
vengi-tools> In file included from /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSBundle.h:6:
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:135:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
vengi-tools> - (NSComparisonResult)compare:(NSString *)string;
vengi-tools> ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:136:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
vengi-tools> - (NSComparisonResult)compare:(NSString *)string options:(NSStringCompareOptions)mask;
vengi-tools> ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:137:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
vengi-tools> - (NSComparisonResult)compare:(NSString *)string options:(NSStringCompareOptions)mask range:(NSRange)rangeOfReceiverToCompare;
vengi-tools> ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:138:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
vengi-tools> - (NSComparisonResult)compare:(NSString *)string options:(NSStringCompareOptions)mask range:(NSRange)rangeOfReceiverToCompare locale:(nullable id)locale; // locale arg used to be a dictionary pre-Leopard. We now accept NSLocale. Assumes the current locale if non-nil and non-NSLocale. nil continues to mean canonical compare, which doesn't depend on user's locale choice.
vengi-tools> ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:139:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
vengi-tools> - (NSComparisonResult)caseInsensitiveCompare:(NSString *)string;
vengi-tools> ^
vengi-tools> /nix/store/d72i1m8nmpisg6rbk4fny5697jyvkp3p-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSString.h:140:1: error: function cannot return function type 'NSComparisonResult' (aka 'int (int)')
vengi-tools> - (NSComparisonResult)localizedCompare:(NSString *)string;
vengi-tools> ^
vengi-tools> fatal error: too many errors emitted, stopping now [-ferror-limit=]
vengi-tools> 20 errors generated.
vengi-tools> [120/914] Building CXX object src/modules/app/CMakeFiles/app.dir/App.cpp.o
vengi-tools> [121/914] Building CXX object src/modules/video/CMakeFiles/video.dir/Buffer.cpp.o
vengi-tools> [122/914] Building CXX object src/modules/video/CMakeFiles/video.dir/FrameBuffer.cpp.o
vengi-tools> [123/914] Building CXX object src/modules/video/CMakeFiles/video.dir/Camera.cpp.o
vengi-tools> [124/914] Building CXX object src/modules/app/CMakeFiles/app.dir/AppCommand.cpp.o
vengi-tools> [125/914] Building CXX object src/modules/image/CMakeFiles/image.dir/Image.cpp.o
vengi-tools> [126/914] Building CXX object contrib/libs/simplecpp/CMakeFiles/simplecpp.dir/simplecpp.cpp.o
vengi-tools> ninja: build stopped: subcommand failed.
error: builder for '/nix/store/yc2bcva17wv9575vy1jg71cl4nm3zmsa-vengi-tools-0.0.33.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/9iprgxck5hxdrhvfcmyfdspwfqrhq9fn-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/333010

1 package failed to build:
vengi-tools
```
