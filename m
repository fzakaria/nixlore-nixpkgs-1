From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-whatsapp: upgrade default config to 0.11.0
Date: Mon, 28 Oct 2024 18:54:51 +0000
Message-ID: <350448.r2399947853@nixpkgs.nixlore.dev>
In-Reply-To: <350448@nixpkgs.nixlore.dev>
References: <350448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350448#pullrequestreview-2399947853
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi!
There has been a [similar PR targeting mautrix-signal](https://github.com/NixOS/nixpkgs/pull/337534).
A few things I considered back then and I'd like to see addressed here too:
- [ ] Reorder the contents of `defaultConfig` to match with the generated example config (`nix-shell -p mautrix-signal --run "mautrix-whatsapp -c example.yaml -e"`)
- [ ] Create an entry in the release notes.
- [ ] Add an entry in the NixOS manual
