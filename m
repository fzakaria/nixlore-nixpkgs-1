From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Fri, 08 Dec 2023 12:55:54 +0000
Message-ID: <272670.c1847119294@nixpkgs.nixlore.dev>
In-Reply-To: <272670@nixpkgs.nixlore.dev>
References: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670#issuecomment-1847119294
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amalgame21 can you check if you also get this issue with `mullvad-browser`?

While both browsers use the same code-base the packages in nixpkgs currently are a bit different.
`tor-browser` uses a bit of a more isolating wrapper script.

I've proposed to change this here: https://github.com/NixOS/nixpkgs/pull/260871
