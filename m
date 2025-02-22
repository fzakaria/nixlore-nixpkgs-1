From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Sat, 22 Feb 2025 21:48:16 +0000
Message-ID: <362637.r2635328056@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#pullrequestreview-2635328056
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, I found the culprit. In the Global options -> Terminal, I can disable hardware acceleration, and then it looks normal. It was Librewolf that garbled the fonts, probably some privacy protection feature. I checked in Chromium, and it looks good with or without hardware acc. LGTM!

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
