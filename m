From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gclient2nix: use buildpackages.jq for cross compilation
Date: Sat, 14 Jun 2025 13:28:06 +0000
Message-ID: <415610.c2972764264@nixpkgs.nixlore.dev>
In-Reply-To: <415610@nixpkgs.nixlore.dev>
References: <415610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415610#issuecomment-2972764264
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron depends on Qt so it's unlikely to work currently (#220320 or equivalent for Qt 6).
