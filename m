From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Wed, 16 Jul 2025 18:45:12 +0000
Message-ID: <421228.rc2211286378@nixpkgs.nixlore.dev>
In-Reply-To: <421228.rc2196218045@nixpkgs.nixlore.dev>
References: <421228@nixpkgs.nixlore.dev> <421228.rc2196218045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421228#discussion_r2211286378
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -754,6 +754,7 @@ in
>    lemmy = runTest ./lemmy.nix;
>    libinput = runTest ./libinput.nix;
>    librenms = runTest ./librenms.nix;
> +  librenms-agent = handleTest ./librenms-agent.nix { };

I will try to implement your suggestions but don't know yet when I will find time for it.
