From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] met: init at 0.0.5
Date: Mon, 13 Jul 2026 11:12:52 +0000
Message-ID: <387282.rc3570147932@nixpkgs.nixlore.dev>
In-Reply-To: <387282.patch.fba094ef77a9@nixpkgs.nixlore.dev>
References: <387282@nixpkgs.nixlore.dev> <387282.patch.fba094ef77a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387282#discussion_r3570147932
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/met/package.nix b/pkgs/by-name/me/met/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "met";
> +  version = "0.0.5";
> +

```suggestion

  __structuredAttrs = true;

```
Required for new packages
