From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.3
Date: Tue, 03 Sep 2024 04:28:48 +0000
Message-ID: <319501.rc1741410181@nixpkgs.nixlore.dev>
In-Reply-To: <319501.rc1655263340@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev> <319501.rc1655263340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501#discussion_r1741410181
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

@SuperSandro2000, can you give me an update on this?
