From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-sops: init at 20250205-1
Date: Sun, 06 Apr 2025 00:50:41 +0000
Message-ID: <392643.rc2030003895@nixpkgs.nixlore.dev>
In-Reply-To: <392643.patch.efca6b2cab78@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev> <392643.patch.efca6b2cab78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643#discussion_r2030003895
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm-sops/package.nix b/pkgs/by-name/he/helm-sops/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "helm-sops";
> +  version = "20250205-1";
> +  src = fetchFromGitHub {
> +    owner = "camptocamp";
> +    repo = "helm-sops";
> +    rev = "20250205-1";

since the project uses tags lets use tags aswell
```
tag = version;
```
