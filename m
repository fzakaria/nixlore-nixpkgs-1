From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_{12,13,14,15}: fix build with Python 3.13
Date: Sat, 31 May 2025 14:13:15 +0000
Message-ID: <412548.c2925230863@nixpkgs.nixlore.dev>
In-Reply-To: <412548@nixpkgs.nixlore.dev>
References: <412548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412548#issuecomment-2925230863
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine. An alternative might be just disabling the tests for older LLVM versions and not needing a patch. Interested in the thoughts of my co-maintainers.
