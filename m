From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drf-pydantic: init at 2.7.1
Date: Sat, 31 May 2025 01:16:36 +0000
Message-ID: <411728.rc2116965507@nixpkgs.nixlore.dev>
In-Reply-To: <411728.patch.7d692b1c1df0@nixpkgs.nixlore.dev>
References: <411728@nixpkgs.nixlore.dev> <411728.patch.7d692b1c1df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411728#discussion_r2116965507
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-pydantic/default.nix b/pkgs/development/python-modules/drf-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    django
> +    pydantic
> +    djangorestframework
> +  ];
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/${src.owner}/${pname}";

```suggestion
    homepage = "https://github.com/georgebv/drf-pydantic";
```
