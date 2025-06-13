From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Fri, 13 Jun 2025 15:00:41 +0000
Message-ID: <416356.c2970675929@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2970675929
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, whatever we do, I feel like what shouldn't be broken is the user experience. So if we do backport breaking changes then we should backport the plugins as well so they both function correctly together. In this regard, it would be cool to have tests that automatically determine whether a plugin works as intended or not for a given Yazi version, but this might be easier said than done.
