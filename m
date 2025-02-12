From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpyro: 0.16.1 -> 0.17.0
Date: Wed, 12 Feb 2025 08:18:30 +0000
Message-ID: <379958.c2652959426@nixpkgs.nixlore.dev>
In-Reply-To: <379958@nixpkgs.nixlore.dev>
References: <379958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379958#issuecomment-2652959426
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get

This is weird, I am able to build `python312Packages.numpyro` on all platforms from the current `master`.
Maybe the tests are flaky and failing for some reason on your machine.
What is your platform? Have you checked if you went OOM at the end of the test suite?
