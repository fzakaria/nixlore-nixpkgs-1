From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 21:54:37 +0000
Message-ID: <365218.rc1885401287@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1885362242@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1885362242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885401287
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,312 @@
> [...]
> +      description = "User account under which archtika runs.";
> +    };
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "archtika";
> +      description = "Group under which archtika runs.";
> +    };

That's alright then! Leave it as is.
