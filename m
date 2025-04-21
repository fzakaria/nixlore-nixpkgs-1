From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Mon, 21 Apr 2025 14:14:50 +0000
Message-ID: <394610.c2818500465@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2818500465
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should enable this by default and have an opt-out in case it breaks things. Still need to review the Python bits closer.

How can we do an opt-out that also removes runtime dependencies? Other hooks I've looked at do something like `if [ -z $dontRunSomeHook ]; then ... ` in the bash script but this will not work for bootstrap.
