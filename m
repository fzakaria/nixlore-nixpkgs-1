From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 28 Jun 2025 20:03:06 +0000
Message-ID: <416148.rc2173510507@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172083933@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172083933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173510507
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +    flags = {
> +      require_email_verification = false;
> +      disable_signup_without_invite = true;
> +      disable_user_create_org = true;
> +      allow_raw_resources = true;
> +      allow_base_domain_resources = true;
> +    };
> +  };

Do you mean 1.2? I noticed some changes for the config logic in 1.3.
