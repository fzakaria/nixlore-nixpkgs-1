From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode-unstable: init at 1.14.0+20231229gita76dac0ae, renode: init at 1.14.0
Date: Sat, 30 Dec 2023 22:13:51 +0000
Message-ID: <277761.rc1438731113@nixpkgs.nixlore.dev>
In-Reply-To: <277761.patch.3e98c29d350f@nixpkgs.nixlore.dev>
References: <277761@nixpkgs.nixlore.dev> <277761.patch.3e98c29d350f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277761#discussion_r1438731113
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +, lib
> +, fetchurl
> +, autoPatchelfHook
> +, writeScript
> +
> +, glibcLocales
> +, python3Packages
> +

```suggestion
```
