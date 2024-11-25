From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Mon, 25 Nov 2024 08:43:26 +0000
Message-ID: <287593.c2497284376@nixpkgs.nixlore.dev>
In-Reply-To: <287593@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#issuecomment-2497284376
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any suggestions on how to avoid this?

https://github.com/autobrr/autobrr/blob/e2df1e4fb8e501fbf1b81b1878c2ae472bf7d62b/internal/config/config.go#L246-L354
I think optimal is to add an `environmentFile` option and specify the secrets in there, since autobrr has env var support
