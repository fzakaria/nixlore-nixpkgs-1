From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep-tree: 0.20.3 -> 0.23.0
Date: Sun, 28 Jul 2024 19:55:25 +0000
Message-ID: <329589.c2254627083@nixpkgs.nixlore.dev>
In-Reply-To: <329589@nixpkgs.nixlore.dev>
References: <329589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329589#issuecomment-2254627083
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

off-by-ones are sometimes due to a race condition, lets retry

@ofborg build dep-tree
