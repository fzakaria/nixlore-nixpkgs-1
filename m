From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2505: mention nvidia package change, add warning to Sway
Date: Tue, 07 Jan 2025 10:17:08 +0000
Message-ID: <371728.c2574907290@nixpkgs.nixlore.dev>
In-Reply-To: <371728@nixpkgs.nixlore.dev>
References: <371728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371728#issuecomment-2574907290
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and forcing users onto the latest version removes their ability to stay on known-working drivers

It uses a priority of 999 (default - 1), so it is easy to override. This basically restores the previous default for Sway users.
