From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 07 May 2024 18:13:45 +0000
Message-ID: <274052.rc1592886199@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1592886199
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,80 @@
> [...]
> +    pantalaimon = {
> +       enable = true;
> +       username = "draupnir";
> +       passwordFile = "/run/secrets/draupnir-password";
> +       options = {
> +        homeserver = "http://localhost:8008";
> +        ssl = false;
> +       }

```suggestion
       };
```
