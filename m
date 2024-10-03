From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlink: init at 0.0.9
Date: Thu, 03 Oct 2024 17:14:24 +0000
Message-ID: <346178.rc1786578275@nixpkgs.nixlore.dev>
In-Reply-To: <346178.rc1786399513@nixpkgs.nixlore.dev>
References: <346178@nixpkgs.nixlore.dev> <346178.rc1786399513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346178#discussion_r1786578275
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    udev
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = wlink;
> +      version = "${version}";

Good to know, thanks!
