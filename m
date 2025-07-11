From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.3.4 -> 9.4.0
Date: Fri, 11 Jul 2025 02:16:27 +0000
Message-ID: <424091.c3060004224@nixpkgs.nixlore.dev>
In-Reply-To: <424091@nixpkgs.nixlore.dev>
References: <424091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424091#issuecomment-3060004224
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need a script to auto run all sub tests under `package.passthru.tests`. Doing it manually is really tiresome :)

I think that is run by nixpkgs-update:
> The tests defined in `passthru.tests`, if any, passed
