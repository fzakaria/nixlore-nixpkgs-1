From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdragon: rename -> dragon-drop (new pkg maintainer)
Date: Mon, 24 Mar 2025 13:10:18 +0000
Message-ID: <392171.rc2010152728@nixpkgs.nixlore.dev>
In-Reply-To: <392171.patch.3fd97beff121@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev> <392171.patch.3fd97beff121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171#discussion_r2010152728
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -21,6 +21,10 @@
>  - [testers.shellcheck](https://nixos.org/manual/nixpkgs/unstable/#tester-shellcheck) now warns when `name` is not provided.
>    The `name` argument will become mandatory in a future release.
>  
> +- `xdragon`-package has been renamed to `dragon-drop`.
> +  `xdragon` is an alias to `dragon-drop` and the package still provides `bin/xdragon`

```suggestion
  `xdragon` is an alias to `dragon-drop` and the package still provides `bin/xdragon`.
```
