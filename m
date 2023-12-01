From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmpp-bridge: init at 0.6.0
Date: Fri, 01 Dec 2023 10:33:50 +0000
Message-ID: <268002.rc1411910125@nixpkgs.nixlore.dev>
In-Reply-To: <268002.patch.5b8f923cab93@nixpkgs.nixlore.dev>
References: <268002@nixpkgs.nixlore.dev> <268002.patch.5b8f923cab93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268002#discussion_r1411910125
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmpp-bridge/package.nix b/pkgs/by-name/xm/xmpp-bridge/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libstrophe
> +  ];
> +
> +strictDeps  = true;

```suggestion
  strictDeps  = true;
```
