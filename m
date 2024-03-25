From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init at unstable-2024-03-16
Date: Mon, 25 Mar 2024 09:47:15 +0000
Message-ID: <298771.rc1537316002@nixpkgs.nixlore.dev>
In-Reply-To: <298771.patch.8a085eb56fd0@nixpkgs.nixlore.dev>
References: <298771@nixpkgs.nixlore.dev> <298771.patch.8a085eb56fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298771#discussion_r1537316002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epub-thumbnailer/package.nix b/pkgs/by-name/ep/epub-thumbnailer/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "epub-thumbnailer";
> +    rev = "035c31e9269bcb30dcc20fed31b6dc54e9bfed63";
> +    hash = "sha256-G/CeYmr+wgJidbavfvIuCbRLJGQzoxAnpo3t4YFJq0c=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    setuptools
> +    wheel

```suggestion
```
that's not required and not actually listed upstream
