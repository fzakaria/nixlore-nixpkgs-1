From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: disable flaky test
Date: Mon, 05 May 2025 18:11:40 +0000
Message-ID: <404247.c2851909153@nixpkgs.nixlore.dev>
In-Reply-To: <404247@nixpkgs.nixlore.dev>
References: <404247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404247#issuecomment-2851909153
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More data: `nix-build -A python313Packages.databricks-sdk` by itself works fine. This lends more weight to the timeout theory.
