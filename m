From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:35:07 +0000
Message-ID: <318727.rc1665267755@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.4bd55f26ca28@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.4bd55f26ca28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665267755
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangosaml2/default.nix b/pkgs/development/python-modules/djangosaml2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "IdentityPython";
> +    repo = "djangosaml2";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-rbmEJuG2mgozpCFOXZUJFxv8v52IRQeaeAKfeUDACeU=";
> +  };
> +
> +  propagatedBuildInputs = [ django defusedxml pysaml2 ];

```suggestion
  dependencies = [ django defusedxml pysaml2 ];
```
