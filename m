From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyscard: fix build
Date: Fri, 01 Nov 2024 14:10:55 +0000
Message-ID: <352828.c2451938891@nixpkgs.nixlore.dev>
In-Reply-To: <352828@nixpkgs.nixlore.dev>
References: <352828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352828#issuecomment-2451938891
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, now the `yubikey-manager-qt` package crashes seconds after starting. So there's probably something still wrong
Edit: the non qt version does seem to be stable, except that it doesn't recognize my yubikey when it's inserted
