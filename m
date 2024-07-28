From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:26:56 +0000
Message-ID: <330232.rc1694258369@nixpkgs.nixlore.dev>
In-Reply-To: <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev> <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694258369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwnat/default.nix b/pkgs/tools/networking/pwnat/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>      homepage    = "http://samy.pl/pwnat/";
>      description = "ICMP NAT to NAT client-server communication";
>      license     = lib.licenses.gpl3Plus;
> -    maintainers = with maintainers; [viric];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = [ ];
```
