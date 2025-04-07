From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 14:34:16 +0000
Message-ID: <396506.rc2031385070@nixpkgs.nixlore.dev>
In-Reply-To: <396506.rc2030216828@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev> <396506.rc2030216828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#discussion_r2031385070
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -338,6 +338,30 @@ in
> [...]
> +    _module.args.enableXWayland = false;
> +  };
> +  cosmic-autologin-noxwayland = runTest {
> +    imports = [ ./cosmic.nix ];
> +    _module.args.testName = "cosmic-autologin-noxwayland";
> +    _module.args.enableAutologin = true;
> +    _module.args.enableXWayland = false;
> +  };

Ack and **thank you**, will add it once we merge this. Don't want to cause too much noise. :)
