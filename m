From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix build if clang
Date: Mon, 22 Apr 2024 01:51:45 +0000
Message-ID: <305821.c2068347059@nixpkgs.nixlore.dev>
In-Reply-To: <305821@nixpkgs.nixlore.dev>
References: <305821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305821#issuecomment-2068347059
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened a couple of PRs that fix similar issues to this one. #305874 #305875 #305877. The problem is this is probably quite widespread among older packages. So do we want to make `-std=c89` the preferred solution or a patch to be submitted to upstream? For many of these packages upstream has long since become unresponsive as well.
