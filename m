From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: disable flaky test
Date: Mon, 05 May 2025 19:16:26 +0000
Message-ID: <404247.c2852084823@nixpkgs.nixlore.dev>
In-Reply-To: <404247@nixpkgs.nixlore.dev>
References: <404247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404247#issuecomment-2852084823
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More data: `nix-build -A python313Packages.databricks-sdk` by itself works fine. This lends more weight to the timeout theory.

Ok, then yes we should probably skip it...
