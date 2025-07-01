From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.8.0 -> 1.8.1
Date: Tue, 01 Jul 2025 17:08:55 +0000
Message-ID: <421497.c3024875141@nixpkgs.nixlore.dev>
In-Reply-To: <421497@nixpkgs.nixlore.dev>
References: <421497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421497#issuecomment-3024875141
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting the commit would make rollbacks easier, so indeed splitting is good practice. But documentation about that isn't particularly clear i suppose.

And in this context, i don't really expect a git revert either.
