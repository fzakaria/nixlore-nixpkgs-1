From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: use nix*Log functions
Date: Sun, 01 Sep 2024 12:45:47 +0000
Message-ID: <338789.c2323325446@nixpkgs.nixlore.dev>
In-Reply-To: <338789@nixpkgs.nixlore.dev>
References: <338789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338789#issuecomment-2323325446
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to do this bottom-up, since changing stdenv is arguably more sensitive.
Further, many changes are happening in them, as part of "getting structuredAttrs to work".
