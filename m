From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: use cargoHash instead of cargoSha256
Date: Mon, 08 Jul 2024 18:46:36 +0000
Message-ID: <325597.c2214929024@nixpkgs.nixlore.dev>
In-Reply-To: <325597@nixpkgs.nixlore.dev>
References: <325597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325597#issuecomment-2214929024
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t look like this fixed the eval error on ofborg. `cargoSha256` is meant to just warn anyway, so I wonder what’s going on here.
