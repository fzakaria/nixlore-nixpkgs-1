From: "Lownin" <Lownin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Mon, 28 Apr 2025 15:47:12 +0000
Message-ID: <402079.c2835696799@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2835696799
X-GitHub-Login: Lownin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this issue as well. I tried taking everything out of my config that depends on node, but it's still trying to build. For now, waiting on a fix to hit stable. Will track workarounds here in case I get impatient.
