From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add auto-epp-go
Date: Mon, 16 Oct 2023 08:29:03 +0000
Message-ID: <261156.rc1360307135@nixpkgs.nixlore.dev>
In-Reply-To: <261156.patch.f11793a088a8@nixpkgs.nixlore.dev>
References: <261156@nixpkgs.nixlore.dev> <261156.patch.f11793a088a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261156#discussion_r1360307135
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp-go.nix b/nixos/modules/services/hardware/auto-epp-go.nix
> @@ -0,0 +1,61 @@
> [...]
> +      };
> +
> +      wantedBy  = [ "multi-user.target" ];
> +    };
> +
> +  };
> +
> +  meta.maintainers = with maintainers; [ ];

same here, although I wasn't aware that modules also have maintainers
