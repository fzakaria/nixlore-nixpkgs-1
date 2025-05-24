From: "gwennlbh" <gwennlbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] issurge: init at 1.2.0
Date: Sat, 24 May 2025 11:56:11 +0000
Message-ID: <410164.rc2105796771@nixpkgs.nixlore.dev>
In-Reply-To: <410164.rc2105338084@nixpkgs.nixlore.dev>
References: <410164@nixpkgs.nixlore.dev> <410164.rc2105338084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410164#discussion_r2105796771
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/issurge/package.nix b/pkgs/by-name/is/issurge/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    docopt
> +    rich
> +  ];
> +
> +  buildInputs = with pkgs; [

> No it didn't

i meant that i *ran* nix-init
