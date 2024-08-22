From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyopengltk: init at 0.0.4
Date: Thu, 22 Aug 2024 18:18:26 +0000
Message-ID: <336360.rc1727614249@nixpkgs.nixlore.dev>
In-Reply-To: <336360.rc1726724049@nixpkgs.nixlore.dev>
References: <336360@nixpkgs.nixlore.dev> <336360.rc1726724049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336360#discussion_r1727614249
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopengltk/default.nix b/pkgs/development/python-modules/pyopengltk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pyopengl
> +    tkinter
> +  ];
> +

I keep forgetting that one everytime
