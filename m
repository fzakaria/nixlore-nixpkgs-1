From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stem: init at 1.8.2
Date: Fri, 05 Apr 2024 03:46:15 +0000
Message-ID: <301559.c2038818202@nixpkgs.nixlore.dev>
In-Reply-To: <301559@nixpkgs.nixlore.dev>
References: <301559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301559#issuecomment-2038818202
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy I think discussing this may be too offtopic for here, but I can't see a way to do that. There are packages that have the same name but might be different packages and so shouldn't be auto-rejected. And checking say the source URL might be weird if it's a diff version or if it's a mirror. I think the current system is generally fine as it is, though if there's a way to do that that I'm not seeing I think making an issue would be appreciated.

@imadnyc yeah, we don't need fully automated, semi is fine.

as for this PR, @Tochiaha tor-prompt binary can be used from `python3Packages.stem` we can also expose it via `python3Packages.stem.toPythonApplication` via by-name
