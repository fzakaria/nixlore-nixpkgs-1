From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Luau: installs libraries + headers
Date: Mon, 22 Jul 2024 14:18:24 +0000
Message-ID: <308906.c2243080523@nixpkgs.nixlore.dev>
In-Reply-To: <308906@nixpkgs.nixlore.dev>
References: <308906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308906#issuecomment-2243080523
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomascft the installPhase is a "lot" of specific code that I am afraid can break easily. Is upstream reluctant to add pkg-config support ? I dont think it's a very used package so if you put yourself as a maintainer, that would be a bit more reassuring.
