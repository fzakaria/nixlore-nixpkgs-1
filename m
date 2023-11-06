From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pydantic_2
Date: Mon, 06 Nov 2023 10:48:33 +0000
Message-ID: <263228.c1794546134@nixpkgs.nixlore.dev>
In-Reply-To: <263228@nixpkgs.nixlore.dev>
References: <263228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263228#issuecomment-1794546134
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pydantic2 contains breaking changes, and many downstream packages are not yet ready for it. A variant like pydantic_2 cannot be included in nixpkgs as the following comment. [#244564 (comment)](https://github.com/NixOS/nixpkgs/pull/244564#issuecomment-1644787817)

If I understand it correctly:
* we can't offer a v2 variant
* we can't upgrade to v2 because of breaking changes

Since more and more packages start to rely on v2: what are our options then?
For example: fastAPI already uses v2.
Not all projects will migrate to v2 in the near future.

Update: also, we can't update packages already using v2.
Naive approach: don't we have the option, to flag a v2 variant as "conflicts with v1"?
