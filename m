From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rq: disable tests on x86_64-darwin
Date: Fri, 06 Jun 2025 09:31:14 +0000
Message-ID: <414468.c2948654189@nixpkgs.nixlore.dev>
In-Reply-To: <414468@nixpkgs.nixlore.dev>
References: <414468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414468#issuecomment-2948654189
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.rq.x86_64-darwin/all

Fails to build like half the time. Please disable only that which causes the issue.
