From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-guest: allow the user to override the open-vm-tools package
Date: Wed, 30 Oct 2024 14:19:33 +0000
Message-ID: <347939.rc1822742036@nixpkgs.nixlore.dev>
In-Reply-To: <347939@nixpkgs.nixlore.dev>
References: <347939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347939#discussion_r1822742036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vmware-guest.nix b/nixos/tests/vmware-guest.nix
> @@ -0,0 +1,82 @@
> [...]
> +          ...
> +        }:
> +        {
> +          virtualisation.vmware.guest = {
> +            enable = true;
> +            headless = true;
> +
> +            # Override the package with non-default

but that's the default
