From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] openmpi & pmix: fix build & evaluation on Darwin
Date: Thu, 08 Aug 2024 00:18:45 +0000
Message-ID: <333016.c2274595383@nixpkgs.nixlore.dev>
In-Reply-To: <333016@nixpkgs.nixlore.dev>
References: <333016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333016#issuecomment-2274595383
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pmix> Running phase: fixupPhase
pmix> calling 'preFixup' function hook '_moveToShare'
pmix> calling 'preFixup' function hook '_multioutDocs'
pmix> calling 'preFixup' function hook '_multioutDevs'
pmix> Patching '/nix/store/wwra6sidx9pw12ckqzhsj857l21k6hnx-pmix-5.0.3-dev/lib/pkgconfig/pmix.pc' includedir to output /nix/store/wwra6sidx9pw12ckqzhsj857l21k6hnx-pmix-5.0.3-dev
pmix> evaling 'fixupOutput' string hook 'if [[ -z "${noAuditTmpdir-}" && -e "$prefix" ]]; then auditTmpdir "$prefix"; fi'
pmix> checking for references to /private/tmp/nix-build-pmix-5.0.3.drv-0/ in /nix/store/q7d2xxf60plkldkz26kgam1k6ri8gjzz-pmix-5.0.3...
pmix> evaling 'fixupOutput' string hook 'if [ -z "${dontGzipMan-}" ]; then compressManPages "$prefix"; fi'
pmix> calling 'fixupOutput' function hook '_moveLib64'
pmix> calling 'fixupOutput' function hook '_moveSbin'
pmix> calling 'fixupOutput' function hook '_moveSystemdUserUnits'
pmix> calling 'fixupOutput' function hook 'patchShebangsAuto'
pmix> patching script interpreter paths in /nix/store/q7d2xxf60plkldkz26kgam1k6ri8gjzz-pmix-5.0.3
pmix> calling 'fixupOutput' function hook '_pruneLibtoolFiles'
pmix> calling 'fixupOutput' function hook '_doStrip'
pmix> stripping (with command strip and flags -S) in  /nix/store/q7d2xxf60plkldkz26kgam1k6ri8gjzz-pmix-5.0.3/lib /nix/store/q7d2xxf60plkldkz26kgam1k6ri8gjzz-pmix-5.0.3/bin
pmix> evaling 'fixupOutput' string hook 'if [[ -z "${noAuditTmpdir-}" && -e "$prefix" ]]; then auditTmpdir "$prefix"; fi'
pmix> checking for references to /private/tmp/nix-build-pmix-5.0.3.drv-0/ in /nix/store/wwra6sidx9pw12ckqzhsj857l21k6hnx-pmix-5.0.3-dev...
pmix> evaling 'fixupOutput' string hook 'if [ -z "${dontGzipMan-}" ]; then compressManPages "$prefix"; fi'
pmix> calling 'fixupOutput' function hook '_moveLib64'
pmix> calling 'fixupOutput' function hook '_moveSbin'
pmix> calling 'fixupOutput' function hook '_moveSystemdUserUnits'
pmix> calling 'fixupOutput' function hook 'patchShebangsAuto'
pmix> patching script interpreter paths in /nix/store/wwra6sidx9pw12ckqzhsj857l21k6hnx-pmix-5.0.3-dev
pmix> calling 'fixupOutput' function hook '_pruneLibtoolFiles'
pmix> calling 'fixupOutput' function hook '_doStrip'
pmix> stripping (with command strip and flags -S) in  /nix/store/wwra6sidx9pw12ckqzhsj857l21k6hnx-pmix-5.0.3-dev/lib /nix/store/wwra6sidx9pw12ckqzhsj857l21k6hnx-pmix-5.0.3-dev/bin
pmix> evaling implicit 'postFixup' string hook
pmix> sed: no input files
pmix> /nix/store/28j5bkydq5fpiy2pllanssqdnk65an0z-stdenv-darwin/setup: line 203: pop_var_context: head of shell_variables not a function context
