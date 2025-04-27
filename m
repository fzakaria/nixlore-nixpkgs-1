From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Sun, 27 Apr 2025 01:27:51 +0000
Message-ID: <396553.rc2061913667@nixpkgs.nixlore.dev>
In-Reply-To: <396553.patch.fd47d5d6b204@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev> <396553.patch.fd47d5d6b204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#discussion_r2061913667
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -4,6 +4,7 @@
>    fetchFromGitHub,
>    cmake,
>    coreutils,
> +  gcc,

Not referenced anymore?
