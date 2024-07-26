From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.asusd.enable` installs the wrong `supergfxctl package
Date: Fri, 26 Jul 2024 19:01:33 +0000
Message-ID: <330225.c2253310794@nixpkgs.nixlore.dev>
In-Reply-To: <330225@nixpkgs.nixlore.dev>
References: <330225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330225#issuecomment-2253310794
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's really not how it works. The `supergfxctl` package tracks latest upstream tags: https://gitlab.com/asus-linux/supergfxctl/-/tags, and is independent from the `supergfxctl` _crate_ used by `asusctl`.
