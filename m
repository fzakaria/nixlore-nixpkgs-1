From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.9.0
Date: Sun, 17 Nov 2024 15:56:59 +0000
Message-ID: <317782.rc1845498666@nixpkgs.nixlore.dev>
In-Reply-To: <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
References: <317782@nixpkgs.nixlore.dev> <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317782#discussion_r1845498666
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +        };
> +      }))
> +    ];
> +
> +  pythonImportsCheck = [ "elia_chat" ];
> +
> +  meta = with lib; {
> +    description = "A snappy, keyboard-centric terminal user interface for interacting with large language models";

```suggestion
    description = "Snappy, keyboard-centric terminal user interface for interacting with large language models";
```
