From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dut: init at 0-unstable-2024-07-31
Date: Sat, 19 Oct 2024 19:52:50 +0000
Message-ID: <326282.c2424176222@nixpkgs.nixlore.dev>
In-Reply-To: <326282@nixpkgs.nixlore.dev>
References: <326282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326282#issuecomment-2424176222
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `broken` is fine and IMO preferred in this case, but `meta.platforms` is still unset. Please consider `platforms = lib.platforms.all;`

`mkDerivation` does not set a default `meta.platforms` like most other builders.
