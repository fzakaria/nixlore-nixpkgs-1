From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 17.2.9 -> 17.3.6
Date: Fri, 25 Oct 2024 05:28:39 +0000
Message-ID: <350915.c2436866465@nixpkgs.nixlore.dev>
In-Reply-To: <350915@nixpkgs.nixlore.dev>
References: <350915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350915#issuecomment-2436866465
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this appears to work, but it's definitely not the intended way to use the bundled git. I'm unsure how much we would need to change to get it to function, however. It would be good to have some more eyes on this.

(We're still using the `git` target and copying the binaries over for the gitaly binary to embed)
