From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snapweb: init at 0.8.0
Date: Wed, 09 Oct 2024 18:40:56 +0000
Message-ID: <347536.rc1793998696@nixpkgs.nixlore.dev>
In-Reply-To: <347536.patch.30d0cf4bdeb7@nixpkgs.nixlore.dev>
References: <347536@nixpkgs.nixlore.dev> <347536.patch.30d0cf4bdeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347536#discussion_r1793998696
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapweb/package.nix b/pkgs/by-name/sn/snapweb/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "snapweb";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "badaix";
> +    repo = "snapweb";
> +    rev = "v${version}";
> +    sha256 = "sha256-rrJmuTFk2dC+GqYmBZ+hu5hx1iknAgSWjr22S7bfmEE=";

```suggestion
    hash = "sha256-rrJmuTFk2dC+GqYmBZ+hu5hx1iknAgSWjr22S7bfmEE=";
```
