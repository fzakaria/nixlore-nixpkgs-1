From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MozillaVPN cannot connect - segmentation fault
Date: Fri, 25 Jul 2025 17:42:04 +0000
Message-ID: <348286.c3119709525@nixpkgs.nixlore.dev>
In-Reply-To: <348286@nixpkgs.nixlore.dev>
References: <348286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348286#issuecomment-3119709525
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A segfault is obviously a bug, and the upstream issue for that is still open, but the most likely reason you’re running into it is that you forgot to enable the mozillavpn service ([`services.mozillavpn.enable = true`](https://search.nixos.org/options?channel=unstable&query=services.mozillavpn.enable) on NixOS).
