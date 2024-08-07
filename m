From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: added zenity to dependencies
Date: Wed, 07 Aug 2024 08:52:15 +0000
Message-ID: <332917.c2272959996@nixpkgs.nixlore.dev>
In-Reply-To: <332917@nixpkgs.nixlore.dev>
References: <332917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332917#issuecomment-2272959996
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not advise patching the call because it all ends up in a zip (jar files are zipped) so the reference could get compressed and nix would miss it.

i'll try, at least try. found existing `makeWrapper` [here](https://github.com/s0me1newithhand7s/nixpkgs/blob/ffd7f6d00feb1a6de195fb2b0774f54074009d27/pkgs/games/mindustry/default.nix#L193) and [here](https://github.com/s0me1newithhand7s/nixpkgs/blob/ffd7f6d00feb1a6de195fb2b0774f54074009d27/pkgs/games/mindustry/default.nix#L216) (sorry for links on me).
