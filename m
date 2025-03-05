From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_32-bin, electron-chromedriver_32: 32.3.2 -> 32.3.3
Date: Wed, 05 Mar 2025 13:11:10 +0000
Message-ID: <387264.c2700891333@nixpkgs.nixlore.dev>
In-Reply-To: <387264@nixpkgs.nixlore.dev>
References: <387264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387264#issuecomment-2700891333
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You likely want to wait with electron_35 source builds until I have opened and merged the chromium M133 -> M134 PR.

And I hope you are aware of the implications of this.
I can only assume if you feel like this is the right time to reintroduce source builds again, that you
- have onboarded a bunch of new folks to electron.meta.maintainers
- can open, review and merge PRs for security critical releases within 72h (give or take)
- unbreak electron in a time manner when staging inevitably breaks it again
- will remove releases, both source and binary, that went EOL
- are aware that this puts additional strain on the chromium maintainers

I will not block this PR, but I am genuinely offended by this.
In the same way that you closed #295770 as resolved without solving the underlying issue.

But hey, maybe you could ask @yuyuyureka if she wants to add herself to electron.meta.maintainers again.
