From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: disable flaky test
Date: Mon, 05 May 2025 07:25:40 +0000
Message-ID: <404247.c2850132400@nixpkgs.nixlore.dev>
In-Reply-To: <404247@nixpkgs.nixlore.dev>
References: <404247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404247#issuecomment-2850132400
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Discovered an on-again/off-again failing test while running `nixpkgs-review` in #404232
> 
>     1. Disabled the offending test. Removes a future Hydra failure.

Are you sure this test is that problematic?
I would say that if no hydra failure has happened yet, we shouldn't disable it. I have been able to build `databricks-sdk` on all platforms recently.
