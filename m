From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] fwupd: 1.9.25 -> 2.0.1
Date: Sun, 24 Nov 2024 10:56:51 +0000
Message-ID: <358659.c2495937110@nixpkgs.nixlore.dev>
In-Reply-To: <358659@nixpkgs.nixlore.dev>
References: <358659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358659#issuecomment-2495937110
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of waiting for Ofborg eval, you can try out the new GH eval action. 

However this does not automatically start for github-actions bot created PRs. So you can either force push, or quickly close+reopen the PR, like I have done now, to trigger the workflow (it will think that a human has opened the PR)
