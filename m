From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Wed, 03 Jun 2026 05:47:14 +0000
Message-ID: <418848.c4609482020@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-4609482020
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a spare minute and started poking around yesterday and ran into a couple things:
- `electron_36` was removed, so I was wondering why would we want to pin it to a specific version anyway? Are there hard dependencies from upstream side?
- with `eclectron` I got a step further, but while figuring out how to update the `missing_hashes.json` my time frame ran out
