From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: use cargoHash instead of cargoSha256
Date: Mon, 08 Jul 2024 18:48:00 +0000
Message-ID: <325597.c2214931406@nixpkgs.nixlore.dev>
In-Reply-To: <325597@nixpkgs.nixlore.dev>
References: <325597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325597#issuecomment-2214931406
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see – `inherit cargoHash;` was causing the error before. I have no idea why it’s still broken, though.
