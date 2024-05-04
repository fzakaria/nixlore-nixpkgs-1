From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Luau: installs libraries + headers
Date: Sat, 04 May 2024 13:00:16 +0000
Message-ID: <308906.c2094154979@nixpkgs.nixlore.dev>
In-Reply-To: <308906@nixpkgs.nixlore.dev>
References: <308906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308906#issuecomment-2094154979
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you check  the difference in closure size with `nix path-info -Sh <DRV>` ? headers or libraries sometimes come out into different outputs to minimize closure size.
