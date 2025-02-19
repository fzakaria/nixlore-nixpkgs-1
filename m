From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-settings-daemon: schemas not taken into consideration by GSettings - its folder doesn't appear in $XDG_DATA_DIRS
Date: Wed, 19 Feb 2025 08:08:30 +0000
Message-ID: <383262.c2667855077@nixpkgs.nixlore.dev>
In-Reply-To: <383262@nixpkgs.nixlore.dev>
References: <383262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383262#issuecomment-2667855077
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is by design: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-786933710 https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-354689755.

So in NixOS, I assume you will need to add `mate.mate-settings-daemon` to your [`buildInputs`](https://github.com/ALEX11BR/ThemeChanger/blob/488ade6fa4d173397303bb0a2cd9fcdcbfe20f89/default.nix#L16) if you need `org.mate.org.mate.peripherals-mouse`.
