From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: service fails to start, wrong go version is probably used for build
Date: Fri, 27 Oct 2023 13:55:39 +0000
Message-ID: <263580.c1782962416@nixpkgs.nixlore.dev>
In-Reply-To: <263580@nixpkgs.nixlore.dev>
References: <263580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263580#issuecomment-1782962416
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank Thank you for the quick fix, I tried to build your branch on my kind of weak Linux server, but I think it ran out of memory, so I can't test it right now unfortunately.

Are there any tests in place for the module that check if it can start correctly? Maybe implementing something like that could save time in the future
