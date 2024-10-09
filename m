From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Wed, 09 Oct 2024 22:42:35 +0000
Message-ID: <345980.c2403550212@nixpkgs.nixlore.dev>
In-Reply-To: <345980@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#issuecomment-2403550212
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I guess if we're fixing the conditional anyway, might as well add a `!(stdenv.hostPlatform.isRiscV && stdenv.cc.isGNU)` check…
