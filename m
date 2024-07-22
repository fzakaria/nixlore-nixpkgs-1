From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimme-aws-creds: fix build override fido2 dependency
Date: Mon, 22 Jul 2024 20:16:15 +0000
Message-ID: <324373.rc1687093174@nixpkgs.nixlore.dev>
In-Reply-To: <324373.patch.945fe9d4941b@nixpkgs.nixlore.dev>
References: <324373@nixpkgs.nixlore.dev> <324373.patch.945fe9d4941b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324373#discussion_r1687093174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -14,11 +14,22 @@ let
>        fido2 = super.fido2.overridePythonAttrs (oldAttrs: rec {
>          version = "0.9.3";
>          format = "setuptools";
> +        pyproject = null;

```suggestion
```
Isn't this working?
