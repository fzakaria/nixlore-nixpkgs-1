From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Wed, 28 May 2025 03:02:03 +0000
Message-ID: <411564.c2914745293@nixpkgs.nixlore.dev>
In-Reply-To: <411564@nixpkgs.nixlore.dev>
References: <411564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411564#issuecomment-2914745293
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. Thank you for contributing.

The both sources[^1][^2] definitely have dangling symlinks for some reason. (And it seems like a coincidence that the two were found at once.)

I'll try to fix it on upstream, but if it delays too much, we'll need to pin the source. (or mark as broken)

[^1]: https://extensions.gnome.org/extension-data/TeaTimerzener.sbg.at.v13.shell-extension.zip
[^2]: https://extensions.gnome.org/extension-data/pwcalcthilomaurer.de.v32.shell-extension.zip
