From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Sun, 25 Aug 2024 20:41:21 +0000
Message-ID: <337109.r2259368366@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#pullrequestreview-2259368366
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remember correctly, qbittorrent-nox will want you to accept some kind of legal agreement or it won't start. How is this supposed to be handled?

In [my module](https://gitlab.com/misuzu/nixos-configuration/-/blob/main/common/modules/nixosModules/qbittorrent/default.nix#L59) I can just set `services.qbittorrent.settings.LegalNotice.Accepted = true;`, something like this would be great. There could also be an assert like [this](https://github.com/NixOS/nixpkgs/blob/c374d94f1536013ca8e92341b540eba4c22f9c62/nixos/modules/services/games/minecraft-server.nix#L272).
