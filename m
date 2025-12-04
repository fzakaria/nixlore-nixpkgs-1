From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Thu, 04 Dec 2025 16:03:53 +0000
Message-ID: <398667.rc2589669552@nixpkgs.nixlore.dev>
In-Reply-To: <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2589669552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,441 @@
> [...]
> +                      host_name = mkOption {
> +                        type = types.str;
> +                        default = "headplane-agent";
> +                        description = "Optionally change the name of the agent in the Tailnet";
> +                      };
> +
> +                      cache_ttl = mkOption {
> +                        type = types.int;

```suggestion
                        type = types.ints.positive;
```
