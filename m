From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `codium` dumps core when using Wayland
Date: Mon, 12 Feb 2024 21:34:57 +0000
Message-ID: <288391.c1939623851@nixpkgs.nixlore.dev>
In-Reply-To: <288391@nixpkgs.nixlore.dev>
References: <288391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288391#issuecomment-1939623851
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah. `~/.config/VSCodium/GPUCache` or `~/.config/VSCodium/Crashpad` had something `codium` didn't like. Clearing those folders out got `codium` to launch again.
