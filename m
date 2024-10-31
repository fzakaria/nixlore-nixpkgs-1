From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tatl: init at 1.0
Date: Thu, 31 Oct 2024 08:24:01 +0000
Message-ID: <345648.rc1824061499@nixpkgs.nixlore.dev>
In-Reply-To: <345648.patch.92cf95af709e@nixpkgs.nixlore.dev>
References: <345648@nixpkgs.nixlore.dev> <345648.patch.92cf95af709e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345648#discussion_r1824061499
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tatl/package.nix b/pkgs/by-name/ta/tatl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +      $out/bin/tatl
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "The implementation of a tableau-based decision procedure for the full Alternating-time Temporal Logic (ATL*).";

```suggestion
    description = "Implementation of a tableau-based decision procedure for the full Alternating-time Temporal Logic (ATL*)";
```
