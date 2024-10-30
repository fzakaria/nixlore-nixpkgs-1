From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Wed, 30 Oct 2024 22:00:02 +0000
Message-ID: <278704.r2406365186@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#pullrequestreview-2406365186
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Lastly the script has gotten a bit convoluted and hard to read. It might be good idea to move the shell part into an actual `backup.sh` to make it easier to see whats going on, similar to how [vaultwarden](https://github.com/NixOS/nixpkgs/blob/39495b6479aa8f8c132281090899ed0ea09d01bf/nixos/modules/services/security/vaultwarden/default.nix) does it.
Sorry for the large mount of nitpicking. All in all it looks great.
