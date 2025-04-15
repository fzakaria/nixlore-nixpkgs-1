From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry_3: init at 3.8.7
Date: Tue, 15 Apr 2025 07:01:25 +0000
Message-ID: <398534.c2804027788@nixpkgs.nixlore.dev>
In-Reply-To: <398534@nixpkgs.nixlore.dev>
References: <398534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398534#issuecomment-2804027788
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you know, I'm all for using the different yarn packaging tools to make things easier (as I stated in my original PR), but you raised an important point in [this comment](https://github.com/NixOS/nixpkgs/pull/355053#pullrequestreview-2744864265):
>If we don't really understand what yarn is doing under the hood to arrive at this hash, it will explode in our faces sooner or later.

So how exactly is adding yarn berry 3 to nixpkgs helping your argument? Isn't it worth waiting for [your own prototype](https://github.com/NixOS/nixpkgs/pull/355053#issuecomment-2781672068) to mitigate this problem and not rush to integrate yarn berry 3?
