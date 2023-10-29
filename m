From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sun, 29 Oct 2023 21:07:27 +0000
Message-ID: <263242.rc1375512615@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1375167391@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1375167391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375512615
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6975,6 +6975,8 @@ self: super: with self; {
>  
>    mpmath = callPackage ../development/python-modules/mpmath { };
>  
> +  mpris_server = callPackage ../development/python-modules/mpris_server { };

Done
