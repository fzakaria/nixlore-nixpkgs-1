From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshBootstrapTools.bootstrapTools: update for new SDK pattern
Date: Fri, 11 Oct 2024 22:39:09 +0000
Message-ID: <348000.rc1797475969@nixpkgs.nixlore.dev>
In-Reply-To: <348000.rc1797474330@nixpkgs.nixlore.dev>
References: <348000@nixpkgs.nixlore.dev> <348000.rc1797474330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348000#discussion_r1797475969
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/test-bootstrap-tools.nix b/pkgs/stdenv/darwin/test-bootstrap-tools.nix
> @@ -30,7 +31,7 @@ builtins.derivation {
>      mkdir -p $out/bin
>  
>      for exe in $tools/bin/*; do
> -      [[ $exe =~ bunzip2|codesign.*|false|install_name_tool|ld|lipo|pbzx|ranlib|rewrite-tbd|sigtool ]] && continue
> +      [[ $exe =~ bunzip2|codesign.*|false|install_name_tool|jq|ld|lipo|pbzx|ranlib|sigtool|tapi ]] && continue

`tapi` supports `--version`

```shell
./tapi --version
TAPI version 15.0.0 (tapi-1500.0.12.3)
```
