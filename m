From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: allow the use of a token file
Date: Sat, 12 Apr 2025 21:40:36 +0000
Message-ID: <392769.c2799048629@nixpkgs.nixlore.dev>
In-Reply-To: <392769@nixpkgs.nixlore.dev>
References: <392769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392769#issuecomment-2799048629
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, haven't tested.

This is intended for flakes users because the entire config is copied into the store, so you need a file out of tree.

I'll promptly test with HM and report back.
