From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Thu, 01 May 2025 13:28:44 +0000
Message-ID: <396793.c2844848401@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2844848401
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s still not clear why the Google Fonts version doesn’t have the issue. Can we do something in nixpkgs so our version also works without `useEmbeddedBitmaps`?

Interesting that the nixpkgs-built font and also the already built fonts included in the source are 11M while the Google Fonts one is 24M
