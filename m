From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdi: init at 1.7.1
Date: Mon, 30 Sep 2024 11:08:30 +0000
Message-ID: <344977.rc1780910874@nixpkgs.nixlore.dev>
In-Reply-To: <344977.rc1779462525@nixpkgs.nixlore.dev>
References: <344977@nixpkgs.nixlore.dev> <344977.rc1779462525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344977#discussion_r1780910874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpp/package.nix b/pkgs/by-name/zp/zpp/package.nix
> @@ -0,0 +1,3 @@
> +{ python3Packages }:

> Isn't that the new recommended way ?

I thought that is for new packages like pdi, not for "aliases", short hands or multi version packages where I think this exactly falls into it.
