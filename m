From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: init at 2.2.4
Date: Mon, 11 Nov 2024 08:00:44 +0000
Message-ID: <330051.rc1836097091@nixpkgs.nixlore.dev>
In-Reply-To: <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
References: <330051@nixpkgs.nixlore.dev> <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330051#discussion_r1836097091
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  util-linux,
> +  libXdmcp,
> +  libXtst,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "hardinfo2";
> +  version = "2.1.12-unstable-2024-2024-08-23";

```suggestion
  version = "2.1.12-unstable-2024-08-23";
```
