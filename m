From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pythonPackages312.xformers
Date: Mon, 07 Jul 2025 06:33:52 +0000
Message-ID: <412544.c3043641066@nixpkgs.nixlore.dev>
In-Reply-To: <412544@nixpkgs.nixlore.dev>
References: <412544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412544#issuecomment-3043641066
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate the success and failure revisions; I'm trying to work out what changed. Interestingly, the older failing revision uses much more time, CPU and RAM. Is it building for more architectures somehow?
