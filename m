From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 05:48:43 +0000
Message-ID: <337109.c2309372058@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#issuecomment-2309372058
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I remember correctly, qbittorrent-nox will want you to accept some kind of legal agreement or it won't start. How is this supposed to be handled?
> 
> In [my module](https://gitlab.com/misuzu/nixos-configuration/-/blob/50c9fc24da4b95c8f0349739688107dbba31a58e/common/modules/nixosModules/qbittorrent/default.nix#L18) I can just set `services.qbittorrent.settings.LegalNotice.Accepted = true;`, something like this would be great. There could also be an assert like [this](https://github.com/NixOS/nixpkgs/blob/c374d94f1536013ca8e92341b540eba4c22f9c62/nixos/modules/services/games/minecraft-server.nix#L272).

I believe the desktop app does, But I installed this to test it on my desktop and I was never prompted once to agree to it. It's likely a bug on their end, and even if we added an assert the eula would still show up. It's not like with minecraft where you could write `true` to a file and have it be accepted I believe.
