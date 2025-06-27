From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: juno-theme: GTK4 Apps fail to find theme
Date: Fri, 27 Jun 2025 13:58:07 +0000
Message-ID: <420537.c3013180870@nixpkgs.nixlore.dev>
In-Reply-To: <420537@nixpkgs.nixlore.dev>
References: <420537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420537#issuecomment-3013180870
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be enough to bump https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ju/juno-theme/package.nix#L10 to 0.0.2, since that release already exists in @gvolpe's fork https://github.com/gvolpe/Juno/releases/tag/0.0.2
