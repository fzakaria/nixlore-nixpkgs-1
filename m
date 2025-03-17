From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] run-scaled: remove
Date: Mon, 17 Mar 2025 13:25:48 +0000
Message-ID: <390627.rc1998729186@nixpkgs.nixlore.dev>
In-Reply-To: <390627.rc1998521272@nixpkgs.nixlore.dev>
References: <390627@nixpkgs.nixlore.dev> <390627.rc1998521272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390627#discussion_r1998729186
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1348,6 +1348,7 @@ mapAliases {
>    rtx = mise; # Added 2024-01-05
>    runCommandNoCC = runCommand;
>    runCommandNoCCLocal = runCommandLocal;
> +  run-scaled = throw "run-scaled has been removed from nixpkgs"; # Added 2025-03-17

Done
