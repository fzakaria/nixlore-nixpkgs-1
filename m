From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.8.2 -> 3.8.3
Date: Fri, 11 Oct 2024 16:33:53 +0000
Message-ID: <347541.c2407760942@nixpkgs.nixlore.dev>
In-Reply-To: <347541@nixpkgs.nixlore.dev>
References: <347541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347541#issuecomment-2407760942
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Application builds with `nix-build -E 'with import <nixpkgs> {}; callPackage ./spotube.nix {}'` and I can play and skip tracks via the systray tooltip, but the gui does not display. I get the following error:
```sh
❯ ./result/bin/spotube

(spotube:2672451): Atk-CRITICAL **: 12:31:25.009: atk_socket_embed: assertion 'plug_id != NULL' failed
package:media_kit_libs_linux registered.
```
