From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turn-rs: init at 3.1.0
Date: Wed, 18 Sep 2024 22:54:49 +0000
Message-ID: <338928.rc1765855452@nixpkgs.nixlore.dev>
In-Reply-To: <338928.patch.1a742a9f8022@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev> <338928.patch.1a742a9f8022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928#discussion_r1765855452
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/turn-rs.nix b/nixos/modules/services/misc/turn-rs.nix
> @@ -0,0 +1,86 @@
> [...]
> +              transport = "tcp";
> +              bind = "127.0.0.1:3478";
> +              external = "127.0.0.1:3478";
> +            }
> +          ];
> +        };
> +
> +        auth = {

```suggestion
        auth.static_credentials = {
```
