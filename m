From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Wed, 30 Apr 2025 20:14:45 +0000
Message-ID: <396793.c2843177183@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2843177183
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://discourse.nixos.org/t/firefox-doesnt-render-noto-color-emojis/51202/3 useEmbeddedBitmaps worked for me... this is a total nightmare, I hate fonts

`useEmbeddedBitmaps` fixed it for me too in firefox. (I guess imagemagick is not able to handle such fonts, but that's not important)

But if the default `false` setting causes random breakages like this it should probably default to `true` instead? The only "downside" to this I could find is that apparently some (unfree) Microsoft fonts show their bitmap versions instead of their vector versions.
