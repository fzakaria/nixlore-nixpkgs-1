From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yaziPlugins: add more to set
Date: Wed, 16 Apr 2025 00:11:18 +0000
Message-ID: <398038.c2807825478@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038#issuecomment-2807825478
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I request `hide-preview` and whatever else of the official yazi-rs/plugins plugins are not in the set yet? I think it would make sense to include all of them if we are including some of them right now.

I packaged all of the actively supported ones, I thought. `hide-preview` and `max-preview` were replaced with `toggle-pane`. Looks like I might have missed `piper`.
