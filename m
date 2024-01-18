From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamemode is unable to change the processor scheduler
Date: Thu, 18 Jan 2024 23:53:33 +0000
Message-ID: <280976.c1899401593@nixpkgs.nixlore.dev>
In-Reply-To: <280976@nixpkgs.nixlore.dev>
References: <280976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280976#issuecomment-1899401593
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also trying to add a NixOS test for it, but you can't set the governor of a CPU within a VM, so I just left it out: https://github.com/NixOS/nixpkgs/pull/281909
