From: "soulwhisper" <soulwhisper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: locales are missing from the source tree
Date: Wed, 19 Mar 2025 12:29:08 +0000
Message-ID: <390590.c2736462488@nixpkgs.nixlore.dev>
In-Reply-To: <390590@nixpkgs.nixlore.dev>
References: <390590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390590#issuecomment-2736462488
X-GitHub-Login: soulwhisper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Believe me I made research about directory changing. bind/bindfs is slow. overlayfs is better but complicated for my goals. rewrite a little bit systemd services with a specific app user is just fine. A staging vm example config [here](https://github.com/soulwhisper/nix-config/blob/main/hosts/nix-nas/default.nix).
