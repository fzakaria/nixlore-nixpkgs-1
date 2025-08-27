From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Wed, 27 Aug 2025 07:37:42 +0000
Message-ID: <403580.c3227132513@nixpkgs.nixlore.dev>
In-Reply-To: <403580@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#issuecomment-3227132513
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> similarly we can add basic tests for other shells, python, and node too.

Thanks for the fixes! It was my first time writing NixOS tests.

It turned out though that the tests pass independent of whether fzf-tab-completion is enabled or not because the builtin completion mechanisms handle it equally well. Currently, I can not imagine a test that fails with the builtin completion and succeeds with fzf-tab-completion.
