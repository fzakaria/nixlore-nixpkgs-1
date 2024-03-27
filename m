From: "Pyxels" <Pyxels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartib: 1.0.1 -> 1.1.0
Date: Wed, 27 Mar 2024 08:20:45 +0000
Message-ID: <299200.rc1540647281@nixpkgs.nixlore.dev>
In-Reply-To: <299200.rc1540231363@nixpkgs.nixlore.dev>
References: <299200@nixpkgs.nixlore.dev> <299200.rc1540231363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299200#discussion_r1540647281
X-GitHub-Login: Pyxels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bartib/default.nix b/pkgs/tools/misc/bartib/default.nix
> @@ -2,16 +2,19 @@
> [...]
> +    sha256 = "sha256-eVLacxKD8seD8mxVN1D3HhKZkIDXsEsSisZnFbmhpSk=";
>    };
>  
> -  cargoSha256 = "sha256-1ZFwX7NKIainer7o9dIMxwyycdGW8K9euLHad/tF95w=";
> +  cargoSha256 = "sha256-MVQk055u1Ezs3h7rBe6qSia+K+5+TPiYPHdzZ+53fdM=";
> +  cargoPatches = [
> +    ./update_lock-version.patch
> +  ];

huh that is cool, did not know that
thanks!
