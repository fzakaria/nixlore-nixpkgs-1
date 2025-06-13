From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Fri, 13 Jun 2025 14:58:15 +0000
Message-ID: <416356.c2970668932@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2970668932
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like I am, as a package maintainer, not in a position to decide what is a breaking change and what is not - so I trust the changelog of the project to be correct.

If we do not want to backport breaking changes to our stable branch, and a patch release of the software includes breaking changes, that means that we cannot backport anything of that software - and, as it seems to me, that also means updates to plugins for that software, am I right?
