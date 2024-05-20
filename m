From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.elevenlabs: init at 1.2.2
Date: Mon, 20 May 2024 15:02:50 +0000
Message-ID: <313087.rc1606899393@nixpkgs.nixlore.dev>
In-Reply-To: <313087.patch.6d6b89277823@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev> <313087.patch.6d6b89277823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087#discussion_r1606899393
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    httpx
> +    ipython
> +    pydantic
> +    requests
> +    typing-extensions
> +    websockets
> +  ];
> +

```suggestion
  ];

  pythonImportsCheck = [
    "elevenlabs"
  ];
```
