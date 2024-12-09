From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Mon, 09 Dec 2024 09:08:40 +0000
Message-ID: <349537.rc1875617145@nixpkgs.nixlore.dev>
In-Reply-To: <349537.rc1874770190@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.rc1874770190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1875617145
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -247,192 +254,311 @@ let
> [...]
> +            Capabilities to drop from container
> +          '';
> +          example = literalExpression ''
> +            {
> +              SYS_ADMIN = true;
> +            {
> +          '';
> +        };

>I shouldn't be able to express this, because it has no clear meaning:

I agree in principle that this makes no sense but I feel like this is more of a philosophical question, do we want to have the most correct interface or the one that's going to feel the most familiar for users coming in from other ecosystems. Is there a process for asking the community to vote on something (other than starting a thread on Discourse)? If the users decide they prefer the more correct approach vs the more compatible one I'd be happy to rewrite this
