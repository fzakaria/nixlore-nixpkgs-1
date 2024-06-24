From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab update script broken
Date: Mon, 24 Jun 2024 13:56:04 +0000
Message-ID: <321491.c2186644939@nixpkgs.nixlore.dev>
In-Reply-To: <321491@nixpkgs.nixlore.dev>
References: <321491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321491#issuecomment-2186644939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. looks like switching to nix-update would require some other major refactoring because the update.py writes out some json file out. But here is a simpler approach: https://github.com/NixOS/nixpkgs/pull/322179
