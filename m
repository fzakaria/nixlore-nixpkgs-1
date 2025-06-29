From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Sun, 29 Jun 2025 07:54:31 +0000
Message-ID: <419402.c3016388641@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3016388641
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you rebase your changes, you'll have #411609 available which allows you to bypass `--ignore-environment`. I don't know whether this really helps, since you are creating `$HOME/.cache` anyways.
> 
> That may actually work, I don't know if there's any particular reason to do so now that the issue is fixed though unless I'm missing something

Less code? More idiomatic?

Btw, please squash commits and remove the unneeded messages from the squashing.
