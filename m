From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-idzip init at 0.3.9
Date: Thu, 15 Feb 2024 14:01:35 +0000
Message-ID: <289044.rc1491055880@nixpkgs.nixlore.dev>
In-Reply-To: <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
References: <289044@nixpkgs.nixlore.dev> <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289044#discussion_r1491055880
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-idzip/default.nix b/pkgs/development/python-modules/python-idzip/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "test_bufferedio_compat"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Seekable, gzip compatible, compression format";
> +    homepage = "https://github.com/bauman/python-idzip";

Will allow tools (e.g., `nix-update`) to add a link to the upstream changelog to the commit message.

```suggestion
    homepage = "https://github.com/bauman/python-idzip";
    changelog = "https://github.com/bauman/python-idzip/releases/tag/${version}";
```
