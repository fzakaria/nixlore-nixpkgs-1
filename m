From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: fix support for input methods
Date: Sat, 09 Dec 2023 08:01:28 +0000
Message-ID: <272972.c1848317698@nixpkgs.nixlore.dev>
In-Reply-To: <272972@nixpkgs.nixlore.dev>
References: <272972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272972#issuecomment-1848317698
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that "ONLY" `NIX_PROFILES` is required for `fcitx5` to work properly on my machine.
`GTK_IM_MODULE` and `XMODIFIERS` are not required.
