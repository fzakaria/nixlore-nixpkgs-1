From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gossip: init at 0.9
Date: Tue, 02 Apr 2024 01:45:40 +0000
Message-ID: <299712.rc1547042394@nixpkgs.nixlore.dev>
In-Reply-To: <299712.patch.3a66dcbea5e6@nixpkgs.nixlore.dev>
References: <299712@nixpkgs.nixlore.dev> <299712.patch.3a66dcbea5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299712#discussion_r1547042394
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      "speedy-0.8.6" = "sha256-ltJQud1kEYkw7L2sZgPnD/teeXl2+FKgyX9kk2IC2Xg=";
> +    };
> +  };
> +
> +  # See https://github.com/mikedilger/gossip/blob/0.9/README.md.
> +  RUSTFLAGS = "--cfg tokio_unstable";
> +
> +  # Some users might want to add "lang-cjk" for CJK font support, or "rustls-tls(-native)"

```
  # Some users might want to add "lang-cjk" for CJK font support
```

There are a lot of some users, so please add it
