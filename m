From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-web-calendar: 1.42 -> 1.48
Date: Wed, 12 Mar 2025 19:21:04 +0000
Message-ID: <385801.rc1992159708@nixpkgs.nixlore.dev>
In-Reply-To: <385801.patch.56d7ffe96dc1@nixpkgs.nixlore.dev>
References: <385801@nixpkgs.nixlore.dev> <385801.patch.56d7ffe96dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385801#discussion_r1992159708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mergecal/default.nix b/pkgs/development/python-modules/mergecal/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov-stub
> +  ];
> +
> +  pythonImportChecks = [ "mergecal" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
