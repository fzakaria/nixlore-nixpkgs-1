From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Wed, 05 Jun 2024 15:02:37 +0000
Message-ID: <313995.rc1627957907@nixpkgs.nixlore.dev>
In-Reply-To: <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1627957907
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/test.nix b/pkgs/development/python-modules/soundcard/test.nix
> @@ -0,0 +1,41 @@
> [...]
> +    users.extraUsers.root.initialPassword = "";
> +    users.extraUsers.root.hashedPassword = null;
> +    users.extraUsers.root.hashedPasswordFile = null;
> +    users.extraUsers.root.initialHashedPassword = null;
> +    virtualisation.forwardPorts = [
> +      { from = "host"; host.port = 2222; guest.port = 22; }
> +    ];
> +  };

By the way, what does this part to? I'm a bit lost when it comes to these tests.
