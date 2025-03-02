From: "mackereldev" <mackereldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdragon-docker: init at 12.0.4
Date: Sun, 02 Mar 2025 07:00:05 +0000
Message-ID: <386309.c2692591260@nixpkgs.nixlore.dev>
In-Reply-To: <386309@nixpkgs.nixlore.dev>
References: <386309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386309#issuecomment-2692591260
X-GitHub-Login: mackereldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we can add passthru.tests to the package derivation, utilising runTest or nixosTests (see https://nixos.org/manual/nixpkgs/unstable/#chap-testers), and they run for every update.

Alright, I'll see if running `libdragon init` in a test noticeably increases the time it takes to update. Otherwise, that should suffice.
