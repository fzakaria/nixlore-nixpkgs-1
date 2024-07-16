From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: init at 0.6.0
Date: Tue, 16 Jul 2024 11:56:19 +0000
Message-ID: <324602.rc1679261520@nixpkgs.nixlore.dev>
In-Reply-To: <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
References: <324602@nixpkgs.nixlore.dev> <324602.patch.b9bc4a9d299c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324602#discussion_r1679261520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    # Light weight requirement, can be replaced with "typing" once
> +    # we deprecate Python 3.7 (this will take a while).
> +    typing-extensions
> +    wheel
> +  ];
> +
> +  meta = {
> +    description = "Run LLMs and AI on Any Cloud";

```suggestion
    description = "Run LLMs and AI on any Cloud";
```
unless the cloud is named Any
