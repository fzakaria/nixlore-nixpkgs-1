From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Wed, 18 Jun 2025 21:07:03 +0000
Message-ID: <417076.rc2155513419@nixpkgs.nixlore.dev>
In-Reply-To: <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.patch.a013d9258c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2155513419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ip4r.nix b/pkgs/servers/sql/postgresql/ext/ip4r.nix
> @@ -0,0 +1,35 @@
> +{
> +  fetchFromGitHub,
> +  gitUpdater,

`gitUpdater` is now unused.
