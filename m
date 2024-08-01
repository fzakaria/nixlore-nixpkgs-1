From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2p26 -> 5.2p32; add upstream fix for `pop_var_context` error
Date: Thu, 01 Aug 2024 16:26:57 +0000
Message-ID: <331540.rc1700477558@nixpkgs.nixlore.dev>
In-Reply-To: <331540.patch.a76707e813b5@nixpkgs.nixlore.dev>
References: <331540@nixpkgs.nixlore.dev> <331540.patch.a76707e813b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331540#discussion_r1700477558
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/bash-5.2-patches.nix b/pkgs/shells/bash/bash-5.2-patches.nix
> @@ -27,4 +27,10 @@ patch: [
>  (patch "024" "1hq23djqbr7s9y2324jq9mxr5bwdkmgizn3zgpchbsqp054k85cp")
>  (patch "025" "0x9hc4silzl4d3zw4p43i5dm7w86k50j47f87lracwfgwy3z8f2i")
>  (patch "026" "1b1fhm1dsi67r8ip17s0xvx2qq31fsxc1g9n3r931dd0k9a1zvln")
> +(patch "027" "0fdbhvs9dkf4knncifh98a76q4gylhyvfrffq5p9q3ag5q58jap1")
> +(patch "028" "1hdacd6sssjshmry1sscdnxxfb2r51bvdyghlfjaqgc9l85phhk0")

Bash-5.2 patch 28: fix terminal pgrp handling in DEBUG trap ([upstream commit](https://git.savannah.gnu.org/cgit/bash.git/commit/?id=7440bd8ba5a6e542cc59754a15871c5a42cdeae9))
