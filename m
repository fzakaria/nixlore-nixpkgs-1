From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghstack: init at 0.9.3
Date: Sun, 15 Sep 2024 20:03:11 +0000
Message-ID: <341572.rc1760311690@nixpkgs.nixlore.dev>
In-Reply-To: <341572.rc1760311049@nixpkgs.nixlore.dev>
References: <341572@nixpkgs.nixlore.dev> <341572.rc1760311049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341572#discussion_r1760311690
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "ghstack";
> +  version = "v0.9.3";



Thank you for the suggestion. I've updated my commit.
