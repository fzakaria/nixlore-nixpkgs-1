From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] miracle-wm: init at 0.3.0
Date: Mon, 24 Jun 2024 22:09:53 +0000
Message-ID: <318815.c2187496204@nixpkgs.nixlore.dev>
In-Reply-To: <318815@nixpkgs.nixlore.dev>
References: <318815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318815#issuecomment-2187496204
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 VM test fails, but so does our miriway one since the mir 2.15 -> 2.17 bump (will trigger a run here to show). Still debugging this, but current miriway works fine on actual hardware so I think this should be *okay*.

@ofborg build miriway miriway.passthru.tests
