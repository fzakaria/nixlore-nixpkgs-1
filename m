From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stu: init at 0.4.2
Date: Tue, 28 May 2024 15:17:51 +0000
Message-ID: <314539.rc1617493503@nixpkgs.nixlore.dev>
In-Reply-To: <314539.rc1617083281@nixpkgs.nixlore.dev>
References: <314539@nixpkgs.nixlore.dev> <314539.rc1617083281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314539#discussion_r1617493503
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stu/package.nix b/pkgs/by-name/st/stu/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  testers,
> +}:
> +let
> +  version = "0.4.2";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "stu";
> +  inherit version;

I personally don't care but it's probably a good idea to follow nix.dev or is there another standard that contradicts it?
