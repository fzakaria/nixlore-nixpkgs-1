From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dnspython: modernize
Date: Thu, 10 Apr 2025 11:38:40 +0000
Message-ID: <397242.rc2037148549@nixpkgs.nixlore.dev>
In-Reply-To: <397242.patch.ee09db7e0dd7@nixpkgs.nixlore.dev>
References: <397242@nixpkgs.nixlore.dev> <397242.patch.ee09db7e0dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397242#discussion_r2037148549
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -13,48 +13,36 @@
>    hatchling,
>    pytestCheckHook,
>    pythonOlder,

```suggestion
```
same with `cacert`
