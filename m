From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.netbox-bgp: init at 0.14.0
Date: Sun, 06 Oct 2024 00:28:22 +0000
Message-ID: <312861.rc1788774200@nixpkgs.nixlore.dev>
In-Reply-To: <312861.patch.7fe0d237bf9a@nixpkgs.nixlore.dev>
References: <312861@nixpkgs.nixlore.dev> <312861.patch.7fe0d237bf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312861#discussion_r1788774200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-bgp/default.nix b/pkgs/development/python-modules/netbox-bgp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.11.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "netbox-community";
> +    repo = "netbox-bgp";
> +    rev = "v${version}";
> +    hash = "sha256-T/+/JxY9Oyf7e70yK8X/ZaENYbV0f0YmGYtaEmnvhgI";

```suggestion
    hash = "sha256-+F7Y+bmxVz/P1C8zG9Uev646zBKvlYOx/pENN1+4Dig=";
```
see ofborg logs
