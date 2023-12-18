From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-markdownextradata-plugin: init at 0.2.4
Date: Mon, 18 Dec 2023 09:44:00 +0000
Message-ID: <271193.rc1429804926@nixpkgs.nixlore.dev>
In-Reply-To: <271193.patch.e94296f5d628@nixpkgs.nixlore.dev>
References: <271193@nixpkgs.nixlore.dev> <271193.patch.e94296f5d628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271193#discussion_r1429804926
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix b/pkgs/development/python-modules/mkdocs-markdownextradata-plugin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdocs
> +    pyyaml
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    click
> +    pyyaml

These don't seem to be necessary.

```suggestion
```
