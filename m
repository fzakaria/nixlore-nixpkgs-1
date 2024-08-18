From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hebg: init 0.2.4
Date: Sun, 18 Aug 2024 11:16:14 +0000
Message-ID: <335566.rc1720952936@nixpkgs.nixlore.dev>
In-Reply-To: <335566.patch.b8393db28431@nixpkgs.nixlore.dev>
References: <335566@nixpkgs.nixlore.dev> <335566.patch.b8393db28431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335566#discussion_r1720952936
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hebg/default.nix b/pkgs/development/python-modules/hebg/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-check
> +    pytest-mock
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
