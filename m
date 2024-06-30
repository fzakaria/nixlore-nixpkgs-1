From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] python3Packages.pdoc: 14.5.0 -> 14.5.1
Date: Sun, 30 Jun 2024 15:47:57 +0000
Message-ID: <323615.c2198603485@nixpkgs.nixlore.dev>
In-Reply-To: <323615@nixpkgs.nixlore.dev>
References: <323615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323615#issuecomment-2198603485
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.pdoc python311Packages.pdoc.passthru.tests python312Packages.pdoc python312Packages.pdoc.passthru.tests
