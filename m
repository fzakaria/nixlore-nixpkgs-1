From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Thu, 27 Mar 2025 16:39:14 +0000
Message-ID: <385587.rc2017086774@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2017086774
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strfry.nix b/nixos/modules/services/web-apps/strfry.nix
> @@ -0,0 +1,162 @@
> [...]
> +        SystemCallArchitectures = "native";
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [
> +    felixzieger
> +  ];

afaiu strfry service should be behind reverse-proxy with https.
Could you please add a doc with an example strfry configuration with nginx+acme? 
```suggestion
  ];
  meta.doc = ./strfry.md;
```
