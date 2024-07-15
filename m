From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkd-notify: fix gobject-introspection typelib lookup
Date: Mon, 15 Jul 2024 11:29:37 +0000
Message-ID: <327285.rc1677678778@nixpkgs.nixlore.dev>
In-Reply-To: <327285.patch.5a210c86b869@nixpkgs.nixlore.dev>
References: <327285@nixpkgs.nixlore.dev> <327285.patch.5a210c86b869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327285#discussion_r1677678778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkd-notify/default.nix b/pkgs/tools/networking/networkd-notify/default.nix
> @@ -20,6 +21,9 @@ buildPythonApplication rec {
>      hash = "sha256-fanP1EWERT2Jy4OnMo8OMdR9flginYUgMw+XgmDve3o=";
>    };
>  
> +  nativeBuildInputs = [
> +    wrapGAppsNoGuiHook
> +  ];

```suggestion
  ];

```
