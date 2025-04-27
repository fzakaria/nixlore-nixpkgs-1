From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wolframclient: init at 1.4.0
Date: Sun, 27 Apr 2025 09:28:47 +0000
Message-ID: <395540.rc2062575489@nixpkgs.nixlore.dev>
In-Reply-To: <395540.patch.74267626a6a8@nixpkgs.nixlore.dev>
References: <395540@nixpkgs.nixlore.dev> <395540.patch.74267626a6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395540#discussion_r2062575489
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wolframclient/default.nix b/pkgs/development/python-modules/wolframclient/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    oauthlib
> +    pyzmq
> +  ];
> +  pythonImportsCheck = [ "wolframclient" ];
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ undefined-moe ];
> +    description = "A Python library with various tools to interact with the Wolfram Language and the Wolfram Cloud.";

```suggestion
    description = "Python library with various tools to interact with the Wolfram Language and the Wolfram Cloud";
```
