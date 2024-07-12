From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.3
Date: Fri, 12 Jul 2024 16:47:38 +0000
Message-ID: <319501.rc1676193220@nixpkgs.nixlore.dev>
In-Reply-To: <319501.rc1655263340@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev> <319501.rc1655263340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501#discussion_r1676193220
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "server-v${version}";
> +    hash = "sha256-rHiH42WpKR1nZjsW+Q4pit1aLbNIKxpYSy7sjPS0WGc=";
> +    fetchSubmodules = true;
> +  };
> +
> +  sourceRoot = "${src.name}/packages/server";
> +
> +  npmDeps = importNpmLock {

I'm sorry for the delay, I have been flooded with e-mails recently.

@SuperSandro2000 what do you mean with "IFD"? If it's the "import from derivation" feature, I'm not familiar with it and how it could relate to this issue.

I'm not quite sure why ofborg is failing to build it, I can locally via `nix-build -A vtsls` as well as calling the derivation in my system. Reading again the specifications for this, what I'm doing still makes sense to me, maybe I am misinterpreting something.
