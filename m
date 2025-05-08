From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.18.0 -> 4.19.0
Date: Thu, 08 May 2025 08:30:55 +0000
Message-ID: <405161.rc2079175310@nixpkgs.nixlore.dev>
In-Reply-To: <405161.patch.0ee203fa7bd4@nixpkgs.nixlore.dev>
References: <405161@nixpkgs.nixlore.dev> <405161.patch.0ee203fa7bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405161#discussion_r2079175310
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
> @@ -8,29 +8,46 @@
>    cadical,
>    pkg-config,
>    libuv,
> +  use-mimalloc ? true,

```suggestion
  enableMimalloc ? true,
```

(standard naming of configure-like options)
