From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php{81,82,83,84}Extensions.pdo_dblib: fix broken condition
Date: Sun, 03 Nov 2024 20:47:43 +0000
Message-ID: <353492.c2453572101@nixpkgs.nixlore.dev>
In-Reply-To: <353492@nixpkgs.nixlore.dev>
References: <353492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353492#issuecomment-2453572101
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, it’s the main PDO extension that’s building successfully, and this is still failing, okay. Maybe we should move this to `meta.badPlatforms` instead. The commit message and PR title need updating, too.
