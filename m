From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] difftastic: 0.56.1 -> 0.58.0
Date: Sat, 25 May 2024 13:00:18 +0000
Message-ID: <314533.rc1614646635@nixpkgs.nixlore.dev>
In-Reply-To: <314533.rc1614635083@nixpkgs.nixlore.dev>
References: <314533@nixpkgs.nixlore.dev> <314533.rc1614635083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314533#discussion_r1614646635
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -1,56 +1,36 @@
> [...]
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "tree_magic_mini-3.0.2" = "sha256-iIX/DeDbquObDPOx/pctVFN4R8GSkD9bPNkNgOLdUJs=";
> -    };
> -  };
> +  cargoSha256 = "sha256-wtWJ32bBoCmx+eGkrOk8o0OQFMhGYZEBEDI1oHn3Zuw=";

Feel free to PR a fix.
