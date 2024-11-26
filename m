From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:17:27 +0000
Message-ID: <341598.rc1859039010@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1859039010
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,230 @@
> [...]
> +          };
> +        };
> +
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            blocklist = {
> +              include_subdomains = lib.mkEnableOption "Include Subdomains";

```suggestion
              include_subdomains = lib.mkEnableOption "include subdomains";
```
