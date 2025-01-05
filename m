From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Sun, 05 Jan 2025 17:21:14 +0000
Message-ID: <371075.rc1903309957@nixpkgs.nixlore.dev>
In-Reply-To: <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1903309957
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.nix b/nixos/modules/services/networking/doh-server.nix
> @@ -0,0 +1,156 @@
> [...]
> +        Type = "simple";
> +        DynamicUser = true;
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ DictXiong ];
> +}

What needs to be added to my `configuration.nix` to get "production" setup for doh-server? Do I need nginx? How nginx needs to be configured? Maybe I can get away without reverse-proxy with `security.acme`? How?
Number one complaint about NixOS is the missing documentation...
```suggestion
  meta.doc = ./doh-server.md;
}
```
