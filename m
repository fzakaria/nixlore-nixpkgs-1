From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: set LimitNOFILE
Date: Fri, 26 Jan 2024 22:45:34 +0000
Message-ID: <283981.c1912793432@nixpkgs.nixlore.dev>
In-Reply-To: <283981@nixpkgs.nixlore.dev>
References: <283981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283981#issuecomment-1912793432
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've recently ran into the same issue and fixed it by setting NOFile to [1048576](https://github.com/NixOS/nixpkgs/commit/1048576a11dc9e4740f95f00e12d44748f5e372e) but the number shouldn't really matter.

lol that number is a git hash !
