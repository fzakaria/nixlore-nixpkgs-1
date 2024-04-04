From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 04 Apr 2024 02:39:29 +0000
Message-ID: <294988.rc1550791000@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1550791000
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,55 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
> +
> +##### New Method {#topythonapplication-function-new-method}
> +
> +The new method consists in registering a reference from `pkgs/by-name`
> +hierarchy, in a `callPackage` fashion. Taking the above `youtube-dl` as an
> +example, the reference is registered at
> +`pkgs/by-name/yo/youtube-dl/package.nix`:
> +

```suggestion

::: {.example #ex-topythonapplication-function-by-name}
# Convert to a Python application and register in `pkgs/by-name`
```
