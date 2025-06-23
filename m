From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:45:36 +0000
Message-ID: <416840.c2994813253@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#issuecomment-2994813253
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added all relevant defaults and left most options nullable for the sake of whoever wants to yeet them from the resulting configuration.

One more thing that I'm contemplating now is to rename `config` to `mainConfig`.

I left `myhostname` at `null` for now, because that would require a treewide change to populate `networking.domain`.
