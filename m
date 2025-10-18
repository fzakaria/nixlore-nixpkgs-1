From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Sat, 18 Oct 2025 00:37:40 +0000
Message-ID: <398667.rc2441481200@nixpkgs.nixlore.dev>
In-Reply-To: <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2441481200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane-agent/package.nix b/pkgs/by-name/he/headplane-agent/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +  CGO_ENABLED = 0;
> +
> +  meta = {
> +    description = "An optional sidecar process providing additional features for headplane";

```suggestion
    description = "Optional sidecar process providing additional features for headplane";
```
