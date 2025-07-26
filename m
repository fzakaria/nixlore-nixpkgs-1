From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Sat, 26 Jul 2025 20:01:48 +0000
Message-ID: <421944.rc2233240691@nixpkgs.nixlore.dev>
In-Reply-To: <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.patch.79b7b996a6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2233240691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,129 @@
> [...]
> +      masterPasswordHash = "pbkdf2$10000$GHMvWyLlHmxvbHuYJHGpEw==$p/CRYB0j8+L3luOHPlFQavBdNoGDLRYs4zmNfH2nhI8=";
> +      key = "2.ftF0K4LPgR1vFPl7gLJI6A==|W2c0OIvS4BsFLIrqiGlbVxbnJLWJPMQaLF2kb+E3u1M=";
> +    };
> +  in
> +  {
> +    name = "vaultwarden-litestream";
> +    meta = {
> +      maintainers = with lib.maintainers; [ ];

Please write yourself into here
