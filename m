From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ibis-framework: disable duckdb test and implementation test
Date: Fri, 11 Jul 2025 16:24:19 +0000
Message-ID: <420628.c3062923754@nixpkgs.nixlore.dev>
In-Reply-To: <420628@nixpkgs.nixlore.dev>
References: <420628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420628#issuecomment-3062923754
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec are we still missing some?

@GaetanLepage yes. We need #421308 to land first and I have to chase down ~10 packages to fix  its nixpkgs-review. 

But first, I have to get through bisecting gpytorch. Since there's a staging merge in the middle of the bisect range, it's taking a while to complete.
