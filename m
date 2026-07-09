From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_202101w: init at 1.0.2
Date: Thu, 09 Jul 2026 14:01:44 +0000
Message-ID: <420219.rc3552198729@nixpkgs.nixlore.dev>
In-Reply-To: <420219.patch.6212eaa047ec@nixpkgs.nixlore.dev>
References: <420219@nixpkgs.nixlore.dev> <420219.patch.6212eaa047ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420219#discussion_r3552198729
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-202101w/package.nix b/pkgs/by-name/ep/epson-202101w/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +let
> +  version = "1.0.2";
> +in
> +stdenv.mkDerivation {
> +  pname = "epson-202101w";
> +  inherit version;
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
Required for new packages. LGTM otherwise.
