From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Fri, 15 Nov 2024 13:03:16 +0000
Message-ID: <356043.rc1843727794@nixpkgs.nixlore.dev>
In-Reply-To: <356043@nixpkgs.nixlore.dev>
References: <356043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356043#discussion_r1843727794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq/package.nix b/pkgs/by-name/bi/bisq/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +let
> +  version = "2.1.2";
> +
> +  bisq-launcher =
> +    args:
> +    writeScript "bisq-launcher" ''
> +      #! ${runtimeShell}
> +

```suggestion
    writeShellScript "bisq-launcher" ''
```
