From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.wolframalpha: init at 5.1.3
Date: Sun, 03 Nov 2024 20:35:37 +0000
Message-ID: <342110.rc1827061426@nixpkgs.nixlore.dev>
In-Reply-To: <342110.patch.bbda2abc320f@nixpkgs.nixlore.dev>
References: <342110@nixpkgs.nixlore.dev> <342110.patch.bbda2abc320f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342110#discussion_r1827061426
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wolframalpha/default.nix b/pkgs/development/python-modules/wolframalpha/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    changelog = "https://github.com/jaraco/wolframalpha/releases/tag/v${version}";
> +    homepage = "https://github.com/jaraco/wolframalpha";
> +    description = "Python Client built against the Wolfram|Alpha v2.0 API.";

```suggestion
    description = "Python Client for the Wolfram|Alpha v2.0 API";
```
