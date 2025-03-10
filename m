From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Mon, 10 Mar 2025 17:44:34 +0000
Message-ID: <344687.rc1987756596@nixpkgs.nixlore.dev>
In-Reply-To: <344687.patch.91b4c97cef42@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.patch.91b4c97cef42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1987756596
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -584,6 +584,7 @@ in {
>    languagetool = handleTest ./languagetool.nix {};
>    lanraragi = handleTest ./lanraragi.nix {};
>    latestKernel.login = handleTest ./login.nix { latestKernel = true; };
> +  lavalink = handleTest ./lavalink.nix {};

New tests should use runTest #386873
