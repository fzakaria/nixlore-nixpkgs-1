From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: init at 1.8.1
Date: Sun, 10 Nov 2024 09:45:49 +0000
Message-ID: <348118.rc1835641965@nixpkgs.nixlore.dev>
In-Reply-To: <348118.patch.4e23975dafc6@nixpkgs.nixlore.dev>
References: <348118@nixpkgs.nixlore.dev> <348118.patch.4e23975dafc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348118#discussion_r1835641965
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      -p:Deterministic=true
> +  '';
> +
> +  passthru = {
> +    inherit (dotnetBuild) fetch-deps;
> +  };
> +
> +  meta = with lib; {

Please set platforms = linux or fix the Darwin build issue
```
Undefined symbols for architecture x86_64:
 "____chkstk_darwin", referenced from:
```
