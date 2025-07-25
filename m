From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright-driver.browsers
Date: Fri, 25 Jul 2025 07:56:10 +0000
Message-ID: <425505.c3116795917@nixpkgs.nixlore.dev>
In-Reply-To: <425505@nixpkgs.nixlore.dev>
References: <425505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425505#issuecomment-3116795917
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you solve this? I still cannot install playwright-driver.browsers due to the libjxl build error.

you probably were using nixpkgs unstable while the fix was not propogated to it from master, now it should be fixed on unstable as well
