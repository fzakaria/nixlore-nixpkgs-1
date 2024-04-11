From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sev-snp-measure: init at 0.0.9
Date: Thu, 11 Apr 2024 14:28:22 +0000
Message-ID: <303158.rc1561121615@nixpkgs.nixlore.dev>
In-Reply-To: <303158.patch.2cb59d78d359@nixpkgs.nixlore.dev>
References: <303158@nixpkgs.nixlore.dev> <303158.patch.2cb59d78d359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303158#discussion_r1561121615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sev-snp-measure/default.nix b/pkgs/development/python-modules/sev-snp-measure/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    hash = "sha256-efW4DMple26S3Jizc7yAvdPjVivyMJq4fEdkuToamGc=";
> +    owner = "virtee";
> +    repo = "sev-snp-measure";
> +    rev = "v${version}";

```suggestion
    owner = "virtee";
    repo = "sev-snp-measure";
    rev = "v${version}";
    hash = "sha256-efW4DMple26S3Jizc7yAvdPjVivyMJq4fEdkuToamGc=";
```
