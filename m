From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.converge`: Deprecate
Date: Thu, 21 Dec 2023 18:45:14 +0000
Message-ID: <275760.c1866780546@nixpkgs.nixlore.dev>
In-Reply-To: <275760@nixpkgs.nixlore.dev>
References: <275760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275760#issuecomment-1866780546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A "conditional" deprecation like we did for unpublishing some module system functions sounds ok to me.
Conditional in the sense that we may revert it if someone comes with a use case.
The deprecation message can refer to the function documentation.
