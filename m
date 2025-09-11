From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 11 Sep 2025 12:16:08 +0000
Message-ID: <354137.c3280310620@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#issuecomment-3280310620
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started rebasing this on master, and I've got it building `pkgsCross.x86_64-cygwin.bash` again.  It's still a very messy, WIP, but I wanted to give a heads up to avoid anyone duplicating work:

https://github.com/corngood/nixpkgs/commits/cygwin-cross2
