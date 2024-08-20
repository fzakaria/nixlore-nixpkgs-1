From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Tue, 20 Aug 2024 16:38:50 +0000
Message-ID: <329938.c2299291506@nixpkgs.nixlore.dev>
In-Reply-To: <329938@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#issuecomment-2299291506
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg test failure on aarch64 is unrelated to this PR:

```
phone # [   62.717030] .phosh-mobile-s[1459]: AdwNavigationSplitView 0x16b06b70 exceeds MobileSettingsWindow height: requested 438 px, 353 px available
phone # [   63.405256] .phosh-mobile-s[1459]: AdwNavigationSplitView 0x16b06b70 exceeds MobileSettingsWindow height: requested 438 px, 353 px available
```
