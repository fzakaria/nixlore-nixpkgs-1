From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-wallpapers: init at 0-unstable-2024-09-27
Date: Wed, 16 Oct 2024 19:22:06 +0000
Message-ID: <348146.rc1803673151@nixpkgs.nixlore.dev>
In-Reply-To: <348146.patch.489ccd84df43@nixpkgs.nixlore.dev>
References: <348146@nixpkgs.nixlore.dev> <348146.patch.489ccd84df43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348146#discussion_r1803673151
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "cosmic-wallpapers";
> +  version = "0-unstable-2024-09-27";

```suggestion
  version = "1.0.0-alpha.2";
```

Please use the upstream tags. See other cosmic-* packages for more information.
