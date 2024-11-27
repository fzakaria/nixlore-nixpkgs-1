From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spsdk: 2.2.1 -> 2.4.0
Date: Wed, 27 Nov 2024 15:50:37 +0000
Message-ID: <359513.rc1860902103@nixpkgs.nixlore.dev>
In-Reply-To: <359513.patch.7413190665da@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev> <359513.patch.7413190665da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513#discussion_r1860902103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "A python wraper for libuuu";

```suggestion
    description = "Python wraper for libuuu";
```
