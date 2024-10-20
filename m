From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dut: init at 0-unstable-2024-07-31
Date: Sun, 20 Oct 2024 11:26:38 +0000
Message-ID: <326282.c2424863755@nixpkgs.nixlore.dev>
In-Reply-To: <326282@nixpkgs.nixlore.dev>
References: <326282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326282#issuecomment-2424863755
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mkDerivation` does not set a default `meta.platforms` like most other builders.

Ohh, that's really useful information, thank you. Added `meta.platforms` now.
