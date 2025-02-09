From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "python3Packages.qtile(-extras)" upgrades
Date: Sun, 09 Feb 2025 13:03:45 +0000
Message-ID: <380524.c2646294034@nixpkgs.nixlore.dev>
In-Reply-To: <380524@nixpkgs.nixlore.dev>
References: <380524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380524#issuecomment-2646294034
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two tests that fail are flaky -- I tried to re-build `python313Packages.qtile-extras` and it succeeded.
