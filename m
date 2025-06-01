From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] microsoft-edge: re-init at 137.0.3296.68
Date: Sun, 01 Jun 2025 19:46:04 +0000
Message-ID: <411663.c2927770358@nixpkgs.nixlore.dev>
In-Reply-To: <411663@nixpkgs.nixlore.dev>
References: <411663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411663#issuecomment-2927770358
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also note the bot can lag a bit behind for such fast moving package. There is a new release on a ~ weekly basis https://learn.microsoft.com/en-us/deployedge/microsoft-edge-relnotes-security and backports also need to be merged.

> That makes sense. So, do the package that have already been added but don't meet the requirements need to be removed?

`microsoft-edge` is not an exception yes, see also #412025, #408759, #408869
