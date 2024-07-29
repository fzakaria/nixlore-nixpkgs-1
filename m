From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support bt_home_hub_5 component
Date: Mon, 29 Jul 2024 21:08:30 +0000
Message-ID: <330934.rc1695962673@nixpkgs.nixlore.dev>
In-Reply-To: <330934.patch.e45bce4ecf9f@nixpkgs.nixlore.dev>
References: <330934@nixpkgs.nixlore.dev> <330934.patch.e45bce4ecf9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330934#discussion_r1695962673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/html-table-parser-python3/default.nix b/pkgs/development/python-modules/html-table-parser-python3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "schmijos";
> +    repo = "html-table-parser-python3";
> +    rev = "v${version}";
> +    hash = "sha256-okYl0T12wVld7GVbFQH2hgEVKXSScipJN/vYaiRVdGY=";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
