From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Sun, 25 May 2025 14:39:28 +0000
Message-ID: <407742.rc2106221143@nixpkgs.nixlore.dev>
In-Reply-To: <407742.patch.7571691b5335@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev> <407742.patch.7571691b5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#discussion_r2106221143
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -710,6 +710,7 @@ in
>    ladybird = handleTest ./ladybird.nix { };
>    languagetool = handleTest ./languagetool.nix { };
>    lanraragi = handleTest ./lanraragi.nix { };
> +  lasuite-meet = runTest ./web-apps/lasuite-meet.nix;
>    latestKernel.login = handleTest ./login.nix { latestKernel = true; };
>    lasuite-docs = runTest ./web-apps/lasuite-docs.nix;

sort
