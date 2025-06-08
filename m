From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 08 Jun 2025 12:36:24 +0000
Message-ID: <392449.rc2134678337@nixpkgs.nixlore.dev>
In-Reply-To: <392449.patch.4dcf0974507e@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev> <392449.patch.4dcf0974507e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#discussion_r2134678337
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alterware-launcher/package.nix b/pkgs/by-name/al/alterware-launcher/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "mxve";
> +    repo = "alterware-launcher";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "1sqh40jhdcbd5nr8lzjqkj4zdg9r2l5cfda3cv6dhwx46qm180gd";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-E3TDgEogpd/YGZnQmre5igxZyZdKQtOx4O4IZEci5II=";

```suggestion
  cargoHash = "sha256-a0lZWGab0KGX8gOBPVOWZ5NRI5hJZ1wEDhIKZ5rxDYY=";
```
