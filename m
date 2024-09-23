From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Hardened Kernel updates for 2024-09-22
Date: Mon, 23 Sep 2024 15:21:35 +0000
Message-ID: <343751.c2368622594@nixpkgs.nixlore.dev>
In-Reply-To: <343751@nixpkgs.nixlore.dev>
References: <343751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343751#issuecomment-2368622594
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would like to take a look but focusing on unbreaking some things on the staging-next cycle (of which linux-hardened is part of such breakage)

I could target this to staging-next where these are currently not building and would be part of fixing them but I don't think other maintainers would notice that test failure until it landed on main :s
