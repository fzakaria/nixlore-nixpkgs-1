From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Thu, 10 Jul 2025 00:00:13 +0000
Message-ID: <421228.rc2196218045@nixpkgs.nixlore.dev>
In-Reply-To: <421228.patch.9be9f909b193@nixpkgs.nixlore.dev>
References: <421228@nixpkgs.nixlore.dev> <421228.patch.9be9f909b193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421228#discussion_r2196218045
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -754,6 +754,7 @@ in
>    lemmy = runTest ./lemmy.nix;
>    libinput = runTest ./libinput.nix;
>    librenms = runTest ./librenms.nix;
> +  librenms-agent = handleTest ./librenms-agent.nix { };

Could you convert the test to use the new `runTest`? It should only require dropping `import ./make-test-python.nix` from the test
