From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 08:45:06 +0000
Message-ID: <261727.c1767976190@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1767976190
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will work on cargo based rust projects (which are by far the majority), but will (AFAICT) not work for meson which can also compile rust (e.g. mesa's rusticl).
