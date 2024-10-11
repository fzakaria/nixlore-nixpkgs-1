From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.8.2 -> 3.8.3
Date: Fri, 11 Oct 2024 16:47:48 +0000
Message-ID: <347541.c2407782760@nixpkgs.nixlore.dev>
In-Reply-To: <347541@nixpkgs.nixlore.dev>
References: <347541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347541#issuecomment-2407782760
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Application builds with `nix-build -E 'with import <nixpkgs> {}; callPackage ./spotube.nix {}'` and I can play and skip tracks via the systray tooltip, but the gui does not display. I get the following error:
>
> ```sh
> ❯ ./result/bin/spotube
> 
> (spotube:2672451): Atk-CRITICAL **: 12:31:25.009: atk_socket_embed: assertion 'plug_id != NULL' failed
> package:media_kit_libs_linux registered.
> ```
Can't look into this right now, but I'll try to later today.

You could run `nix-build -A spotube` from the root of the repository after checking out to my branch. This way you don't have to use `<nixpkgs>`, which uses your channels instead of the checked out repository.

Though I doubt this makes a lot of difference.
