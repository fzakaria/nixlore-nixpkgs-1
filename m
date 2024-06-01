From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.requests: 2.31.0 -> 2.32.3
Date: Sat, 01 Jun 2024 11:39:19 +0000
Message-ID: <315293.c2143417195@nixpkgs.nixlore.dev>
In-Reply-To: <315293@nixpkgs.nixlore.dev>
References: <315293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315293#issuecomment-2143417195
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the 24.05 and 23.11 story for this?

The patch does apply, but the added test is in a part of the suite we don't run (uses httpbin/network access)
