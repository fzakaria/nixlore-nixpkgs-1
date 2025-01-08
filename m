From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: fix broken derivation for darwin devices
Date: Wed, 08 Jan 2025 14:59:14 +0000
Message-ID: <371442.c2577882391@nixpkgs.nixlore.dev>
In-Reply-To: <371442@nixpkgs.nixlore.dev>
References: <371442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371442#issuecomment-2577882391
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noghartt: Just as a heads up in case you didn't see (I stumbled upon your PR by chance): There is PR #352851 that also provides a binary Darwin derivation (but via a specific `calibre-bin` derivation instead of `calibre`). Not sure about its state though.
