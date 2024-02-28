From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Wed, 28 Feb 2024 20:59:34 +0000
Message-ID: <292148.c1969907709@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-1969907709
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It definitely does not work on my box without that override

I mean the override is just a hack instead of a proper solution.

> I gather we intentionally avoid the wrapper here?

But why, if it depends on qt, it is a qt application. The wrapper provides the correct QT_PLUGIN_PATH for the wayland backend (or other qt plugins) to be found.
