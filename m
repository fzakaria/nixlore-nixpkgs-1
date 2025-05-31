From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: fix and enable strictDeps build
Date: Sat, 31 May 2025 19:18:29 +0000
Message-ID: <412489.c2925615573@nixpkgs.nixlore.dev>
In-Reply-To: <412489@nixpkgs.nixlore.dev>
References: <412489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412489#issuecomment-2925615573
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$out depends on a few -dev packages, but I think that was the case before this change as well.
