From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.behave: fix test failure
Date: Sun, 02 Feb 2025 19:29:12 +0000
Message-ID: <378699.c2629524130@nixpkgs.nixlore.dev>
In-Reply-To: <378699@nixpkgs.nixlore.dev>
References: <378699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378699#issuecomment-2629524130
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like dev6 bump breaks `sismic` package. Reverting the bump and just patching to pass tests for python3.11. Leaving the rest to deal to maintainers of sismic and behave.
