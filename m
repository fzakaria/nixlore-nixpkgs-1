From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Thu, 27 Jun 2024 11:30:41 +0000
Message-ID: <322461.rc1656969547@nixpkgs.nixlore.dev>
In-Reply-To: <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.patch.3b9f4e913bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1656969547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    url = "https://www.eudic.net/download/eudic.deb?v=${finalAttrs.version}";
> +    hash = "sha256-UPkDRaqWF/oydH6AMo3t3PUT5VU961EPLcFb5XwOXVs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +    copyDesktopItems

```suggestion
```
there are no deskopItems defined to be copied
