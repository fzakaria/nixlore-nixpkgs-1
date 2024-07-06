From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 18:29:50 +0000
Message-ID: <325074.c2211843262@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211843262
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just asking in Matrix earlier because it was completely unclear to me whether you’re meant to explicitly set `passthru.updateScript` on every “normal” package or if @r-ryantm etc. would work regardless and it’s just pointless noise. So I’d support either this default or much better documentation about things you *should* include in your package. (See also: [More official guidelines in regards to styling choices](https://discourse.nixos.org/t/more-official-guidelines-in-regards-to-styling-choices/48407).)
