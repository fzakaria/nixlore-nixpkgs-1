From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Mon, 01 Jan 2024 19:40:58 +0000
Message-ID: <277443.rc1439076093@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1439076093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mu/default.nix b/pkgs/applications/editors/mu/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    flask
> +  ];
> +
> +  pythonImportsCheck = [ "mu" ];
> +
> +  meta = with lib; {
> +    description = "A simple Python editor for beginner programmers";
> +    homepage = "https://pypi.org/project/mu-editor/";

```suggestion
    homepage = "https://github.com/mu-editor/mu";
```
