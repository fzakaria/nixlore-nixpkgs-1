From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gel: 7.3.0 -> 7.7.0
Date: Sun, 29 Jun 2025 20:26:52 +0000
Message-ID: <419762.c3017074667@nixpkgs.nixlore.dev>
In-Reply-To: <419762@nixpkgs.nixlore.dev>
References: <419762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419762#issuecomment-3017074667
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like hash in unstable and changed again, you can see CI checks failed https://github.com/NixOS/nixpkgs/pull/419762/checks?check_run_id=44980278747

we'll need to investigate why or switch to an other mechanism for fetcing rust/cargo depndencies
