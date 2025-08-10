From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: introduce `mirror://`
Date: Sun, 10 Aug 2025 22:08:10 +0000
Message-ID: <414807.c3172925085@nixpkgs.nixlore.dev>
In-Reply-To: <414807@nixpkgs.nixlore.dev>
References: <414807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414807#issuecomment-3172925085
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm loathe to merge this due to the mirror system. Would #410186 work for your use case?

I guess it does, thanks, that's really helpful.

Still, maybe consider including `download-cf.jetbrains.com` as fallback in nixpkgs? Because I'm not sure how many users are aware of `rewriteURL` existing.
