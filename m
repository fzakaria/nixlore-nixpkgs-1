From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2025.2 -> 2025.3
Date: Thu, 03 Jul 2025 10:50:59 +0000
Message-ID: <422031.c3031808322@nixpkgs.nixlore.dev>
In-Reply-To: <422031@nixpkgs.nixlore.dev>
References: <422031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422031#issuecomment-3031808322
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a note, this won't be backported to `release-25.05` _(Since https://github.com/NixOS/nixpkgs/pull/412105 didn't get backported)_

If we still want `llama.cpp` to have latest version on stable, maybe `llama.cpp` on stable should override `shaderc` in it's package.nix to use this version
