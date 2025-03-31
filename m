From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-source: init at 7.46.0
Date: Mon, 31 Mar 2025 19:43:03 +0000
Message-ID: <388586.r2730343268@nixpkgs.nixlore.dev>
In-Reply-To: <388586@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586#pullrequestreview-2730343268
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of getting this merged first, and then adding the ringrtc from my packaging later.

One more question: I tried to follow the upstream build scripts as closely as possible, and they at least do some more stuff related to the sticker-creator, which is not done here. I would appreciate if someone can find out whether this build step matters.
