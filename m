From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweethome3d: add darwin support
Date: Tue, 04 Feb 2025 12:58:26 +0000
Message-ID: <375760.rc1941118349@nixpkgs.nixlore.dev>
In-Reply-To: <375760@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760#discussion_r1941118349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/darwin/default.nix b/pkgs/applications/misc/sweethome3d/darwin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    darwin.autoSignDarwinBinariesHook
> +    makeBinaryWrapper
> +  ];
> +  buildInputs = [
> +    ant
> +    zulu
> +  ];

```suggestion
    makeBinaryWrapper
    ant
  ];

  buildInputs = [
    zulu
  ];
```
