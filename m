From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildUBoot: specify absolute path of dtc, fix building u-boot 2023.10+
Date: Thu, 04 Jan 2024 20:30:23 +0000
Message-ID: <277997.c1877720875@nixpkgs.nixlore.dev>
In-Reply-To: <277997@nixpkgs.nixlore.dev>
References: <277997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277997#issuecomment-1877720875
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also should this target staging?

I think so, yes.

(I've seen some suggest 1000+ rebuilds go to staging, but our "rebuild*:` labels have red color starting at 500+. Anyway, this seem to be a 2500+ rebuild so I'm pretty sure it's in "staging land".)
