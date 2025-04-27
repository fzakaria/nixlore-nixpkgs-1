From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codeberg-pages: init
Date: Sun, 27 Apr 2025 00:06:18 +0000
Message-ID: <395725.rc2061853551@nixpkgs.nixlore.dev>
In-Reply-To: <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
References: <395725@nixpkgs.nixlore.dev> <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395725#discussion_r2061853551
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/codeberg-pages.nix b/nixos/modules/services/web-apps/codeberg-pages.nix
> @@ -0,0 +1,172 @@
> [...]
> +        example = {
> +          ACME_ACCEPT_TERMS = true;
> +          ENABLE_HTTP_SERVER = true;
> +
> +          HOST = "[::]";
> +          PORT = 443;
> +
> +          GITEA_ROOT = "git.exampledomain.tld";

```suggestion
          GITEA_ROOT = "https://git.exampledomain.tld";
```
