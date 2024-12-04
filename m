From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Wed, 04 Dec 2024 19:06:23 +0000
Message-ID: <349537.rc1870138742@nixpkgs.nixlore.dev>
In-Reply-To: <349537.patch.5a33c1043f0e@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.patch.5a33c1043f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1870138742
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -7,6 +7,53 @@ let
>  
>    defaultBackend = options.virtualisation.oci-containers.backend.default;
>  
> +  capabilities = [

Is this list used anywhere?  I'm not seeing any references to it.
