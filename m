From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Fri, 20 Oct 2023 15:56:29 +0000
Message-ID: <261820.c1772996502@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1772996502
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nerosnm, feel free to try https://github.com/NixOS/nixpkgs/pull/262124, it applies https://github.com/tie/gyp-next/commit/2c73b7900a8e9887cadf5cf9127101e896e06257 to gyp, I’ll open upstream PR tomorrow if this works for you. With this PR, I can build Node.js, ~~but iosevka gets stuck at 66% progress with 100% CPU usage building TTF iosevka-lightitalic and I’m not sure if it’s actually doing anything and how long it should take.~~ edit: iosevka builds too.
