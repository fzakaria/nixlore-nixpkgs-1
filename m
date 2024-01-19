From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 03:04:59 +0000
Message-ID: <275730.rc1458232366@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1458232366
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ctrld.nix b/nixos/tests/ctrld.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ arthsmn ];
> +  };
> +
> +  nodes = {
> +    # machine = { pkgs, ... }: {
> +    #   environment.systemPackages = [ pkgs.dig ];
> +    # };

Were there any plans for this, or should it be removed?
