From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helm-sops: init at 20250205-1(dead)
Date: Sun, 23 Mar 2025 19:46:12 +0000
Message-ID: <392467.rc2009210938@nixpkgs.nixlore.dev>
In-Reply-To: <392467.patch.3882ed1a9463@nixpkgs.nixlore.dev>
References: <392467@nixpkgs.nixlore.dev> <392467.patch.3882ed1a9463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392467#discussion_r2009210938
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm-sops/default.nix b/pkgs/applications/networking/cluster/helm-sops/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "helm-sops";
> +  version = "20250205-1";
> +  src = fetchFromGitHub {
> +    owner = "camptocamp";
> +    repo = "helm-sops";
> +    rev = "20250205-1";

```suggestion
    tag = finalAttrs.version;
```
