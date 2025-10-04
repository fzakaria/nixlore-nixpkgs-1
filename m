From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Sat, 04 Oct 2025 04:33:07 +0000
Message-ID: <318772.rc2403744421@nixpkgs.nixlore.dev>
In-Reply-To: <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev> <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#discussion_r2403744421
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  gitUpdater,
> +}:
> +let
> +  qtMajorVersion = lib.versions.major qtPackages.qtbase.version;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "klassy-qt${qtMajorVersion}";
> +  version = "6.3.breeze6.3.5";

```suggestion
  version = "6.4.breeze6.4.0";
```
