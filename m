From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module improvement: gitlab-runner settings for individual runners
Date: Tue, 30 Jun 2026 06:43:01 +0000
Message-ID: <326256.c4840621770@nixpkgs.nixlore.dev>
In-Reply-To: <326256@nixpkgs.nixlore.dev>
References: <326256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326256#issuecomment-4840621770
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the proposed solution might make sense but my only concern is a bit that now one can set at toplevel  sole downstream runner settings with `settings` and then the same with the proposed solution. But I guess for toml (or is it JSON) its not a problem it will just override etc and the burden is on the Nix user to do the correct things.

I could do a PR on that issue probably during this week, or @StealthyKamereon do you already have one?
