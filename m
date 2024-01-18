From: "lcscosta" <lcscosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Thu, 18 Jan 2024 00:47:13 +0000
Message-ID: <271493.c1897567174@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#issuecomment-1897567174
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lcscosta to get CI passing "pkgs/by-name" check you need to rebase on latest master

@kirillrdy, I fixed the 'pkgs/by-name' task and am currently awaiting the evaluation by ofborg. @Misterio77 helped me in testing the hash mismatch (aarch64 not worked on his machine), I am not confident that I have completely resolved this problem. If the pnpm patch does not work, I plan to try removing the optional dependencies, as I mentioned in the comment above.
