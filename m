From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse-auto-compressor: init
Date: Tue, 18 Feb 2025 20:13:35 +0000
Message-ID: <383168.rc1960529200@nixpkgs.nixlore.dev>
In-Reply-To: <383168.r2624874300@nixpkgs.nixlore.dev>
References: <383168@nixpkgs.nixlore.dev> <383168.r2624874300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383168#discussion_r1960529200
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-synapse-state-compress.nix b/nixos/modules/services/matrix/rust-synapse-state-compress.nix
> @@ -0,0 +1,109 @@
> [...]
> +      default = { };
> +      description = ''
> +        TODO
> +      '';
> +      type =
> +        with types;
> +        submodule {
> +          freeformType = format.type;

there is no reason for this to be a submodule, and if it were you would have to map over the attribute sets instead of calling them directly. 
there is also no format in scope nor would it be useful, what are you trying to do?
