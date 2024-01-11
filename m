From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ns-usbloader crashes when trying to open file picker
Date: Thu, 11 Jan 2024 20:55:11 +0000
Message-ID: <272798.c1887946669@nixpkgs.nixlore.dev>
In-Reply-To: <272798@nixpkgs.nixlore.dev>
References: <272798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272798#issuecomment-1887946669
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks correct, yes. You can try `nix run github:soupglasses/nixpkgs/ns-usbloader/fix-file-picker#ns-usbloader` and see if the PR above fixes it.
