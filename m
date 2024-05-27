From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-startuptime: init at 1.3.2
Date: Mon, 27 May 2024 14:38:22 +0000
Message-ID: <314504.rc1616138671@nixpkgs.nixlore.dev>
In-Reply-To: <314504.rc1614793531@nixpkgs.nixlore.dev>
References: <314504@nixpkgs.nixlore.dev> <314504.rc1614793531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314504#discussion_r1616138671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vim-startuptime/package.nix b/pkgs/by-name/vi/vim-startuptime/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  pname = "vim-startuptime";
> +  version = "1.3.2";

I see. Thank you!
