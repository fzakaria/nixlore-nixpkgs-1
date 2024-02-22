From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satellite: init at 0.4.2
Date: Thu, 22 Feb 2024 19:58:35 +0000
Message-ID: <289156.rc1499868161@nixpkgs.nixlore.dev>
In-Reply-To: <289156.patch.6b9d8372d96d@nixpkgs.nixlore.dev>
References: <289156@nixpkgs.nixlore.dev> <289156.patch.6b9d8372d96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289156#discussion_r1499868161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "tpikonen";
> +    repo = "satellite";
> +    rev = version;
> +    hash = "sha256-VPljvbHsPpBvH//LFs1P0YiyMfQxTLHrrxqnVk261hg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gobject-introspection

```suggestion
    gobject-introspection
    setuptools
```
