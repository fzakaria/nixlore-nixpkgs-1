From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add i3ipc-gjs
Date: Fri, 22 Mar 2024 21:58:22 +0000
Message-ID: <298106.rc1536263862@nixpkgs.nixlore.dev>
In-Reply-To: <298106.patch.10cc1b95f0c0@nixpkgs.nixlore.dev>
References: <298106@nixpkgs.nixlore.dev> <298106.patch.10cc1b95f0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298106#discussion_r1536263862
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3ipc-gjs/package.nix b/pkgs/by-name/i3/i3ipc-gjs/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  pkgs,

Don't use `pkgs`
