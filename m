From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri: 0.4.1 -> 0.5.0
Date: Mon, 23 Jun 2025 17:02:51 +0000
Message-ID: <415445.c2997221725@nixpkgs.nixlore.dev>
In-Reply-To: <415445@nixpkgs.nixlore.dev>
References: <415445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415445#issuecomment-2997221725
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maliit-server` (launched from a script called `lomiri-keyboard` that should set up the environment for it to find & load the keyboard plugin) will start, but very quickly get stuck in a crash loop… So something's still borked somewhere.
