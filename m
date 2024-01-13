From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox (after libxml2 update)
Date: Sat, 13 Jan 2024 06:34:05 +0000
Message-ID: <280591.c1890341468@nixpkgs.nixlore.dev>
In-Reply-To: <280591@nixpkgs.nixlore.dev>
References: <280591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280591#issuecomment-1890341468
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch may help: http://git.pld-linux.org/?p=packages/VirtualBox.git;a=blob;f=libxml2.12.patch;h=60df8c8b04df1b982badca13d867a925e2628fd5;hb=a4c810d

(Can't test as I'm on an aarch64-darwin machine)
