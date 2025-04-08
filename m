From: "mrupnikm" <mrupnikm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-sops: init at 20250205-1
Date: Tue, 08 Apr 2025 05:33:22 +0000
Message-ID: <392643.rc2032411344@nixpkgs.nixlore.dev>
In-Reply-To: <392643.rc2030003895@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev> <392643.rc2030003895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643#discussion_r2032411344
X-GitHub-Login: mrupnikm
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

I am sorry. I don't follow what it is you want me to change.
