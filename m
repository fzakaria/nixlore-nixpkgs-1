From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 27 Feb 2025 02:29:25 +0000
Message-ID: <385040.rc1972729908@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc1971843079@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc1971843079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r1972729908
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
> @@ -0,0 +1,311 @@
> [...]
> +        JID = "${username}@${ejabberd.domain}";
> +        username = "romeo";
> +        password = "juliet";
> +      };
> +    };
> +    # In the future this may be the default setup
> +    # See: https://github.com/NixOS/nixpkgs/pull/312316
> +    ejabberd_config_file =

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/xmpp/ejabberd.nix#L47-L289

Here is the YAML from the Ejabberd test for comparison.
