From: "MarkoMin" <MarkoMin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.48.0 -> 0.51.0
Date: Tue, 02 Apr 2024 13:22:33 +0000
Message-ID: <279591.c2032031321@nixpkgs.nixlore.dev>
In-Reply-To: <279591@nixpkgs.nixlore.dev>
References: <279591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279591#issuecomment-2032031321
X-GitHub-Login: MarkoMin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to be some cache error, because in logs, there are 289 tests in total (3 failed, 1 skipped and 285 passed) while 0.51.0 on my local machine results in total of 331 tests. 

I check the content of the source tarball and sources are good.
