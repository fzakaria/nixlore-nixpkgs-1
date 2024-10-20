From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 15:31:54 +0000
Message-ID: <350030.c2425048184@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030#issuecomment-2425048184
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switching to the new configuration is broken in rev 4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0 and was still working in rev 5633bcff0c6162b9e4b5f1264264611e950c8ec7. This patch has not changed between those commits, but something else in the system introduced a check which checks that all binaries are available in the udev rules. I tried to ask about this in the NixOS Matrix channel, but I didn't find anybody who could tell me what this change was.

`git bisect` should tell you which commit broke your setup.
