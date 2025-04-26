From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codeberg-pages: init
Date: Sat, 26 Apr 2025 22:54:45 +0000
Message-ID: <395725.rc2061727222@nixpkgs.nixlore.dev>
In-Reply-To: <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
References: <395725@nixpkgs.nixlore.dev> <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395725#discussion_r2061727222
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/codeberg-pages.nix b/nixos/modules/services/web-apps/codeberg-pages.nix
> @@ -0,0 +1,172 @@
> [...]
> +              str
> +              int
> +            ]);
> +          };
> +        default = { };
> +        example = {
> +          ACME_ACCEPT_TERMS = true;
> +          ENABLE_HTTP_SERVER = true;

```suggestion
          ACME_ACCEPT_TERMS = "true";
          ENABLE_HTTP_SERVER = "true";
```
