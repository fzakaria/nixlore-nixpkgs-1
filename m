From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] glitchtip: init at 4.0.9
Date: Mon, 18 Nov 2024 12:15:50 +0000
Message-ID: <308647.rc1846485791@nixpkgs.nixlore.dev>
In-Reply-To: <308647.patch.9d4b99705b45@nixpkgs.nixlore.dev>
References: <308647@nixpkgs.nixlore.dev> <308647.patch.9d4b99705b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308647#discussion_r1846485791
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/glitchtip.nix b/nixos/tests/glitchtip.nix
> @@ -0,0 +1,21 @@
> +import ./make-test-python.nix ({ lib, ... }:
> +
> +with lib;

```suggestion
```
Use `lib.` or inherit specific parts of lib.
