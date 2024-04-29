From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] btop: 1.2.13 -> 1.3.0
Date: Mon, 29 Apr 2024 06:21:04 +0000
Message-ID: <290123.c2081965020@nixpkgs.nixlore.dev>
In-Reply-To: <290123@nixpkgs.nixlore.dev>
References: <290123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290123#issuecomment-2081965020
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's platform dependent. The stable channel's version works on my macOS host, but when I tried to use it on a Linux (aarch64) host, I got the above error, then ended up in this thread because using the latest version from unstable solves my problem on Linux.
