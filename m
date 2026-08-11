From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 11 Aug 2026 00:25:30 +0000
Message-ID: <418848.c5247587299@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-5247587299
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR was merged in June, so it naturally will be in stable `26.11`. Backports to released packages usually only happen for updates, but not package additions.
> 
> I started to write a PR for `5.0.2` the other day, but there are some (at least for my skill) non-trivial build errors to fix and some dependencies updates need to be merged first (I.e. yarn-berry).

@VuiMuich Yeah, I looked at it when 5.0.0 was released, but we do indeed need to wait for yarn-berry to be updated, unfortunately
