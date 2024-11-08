From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: init at 1.11.1
Date: Fri, 08 Nov 2024 02:52:18 +0000
Message-ID: <354367.rc1833630800@nixpkgs.nixlore.dev>
In-Reply-To: <354367.patch.05ccba8ceef7@nixpkgs.nixlore.dev>
References: <354367@nixpkgs.nixlore.dev> <354367.patch.05ccba8ceef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354367#discussion_r1833630800
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
> @@ -11,18 +11,35 @@
> [...]
> +    "1.11" = fetchFromGitHub {
> +      owner = "ninja-build";
> +      repo = "ninja";
> +      rev = "v1.11.1";
> +      hash = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
> +    };
> +
> +    "1.12" = fetchFromGitHub {

```suggestion
    "latest" = fetchFromGitHub {
```

this one should be the latest version, we're not trying to pin it to any specific version.
