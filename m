From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vkcube` does not exist on MacOS
Date: Thu, 11 Jan 2024 04:58:43 +0000
Message-ID: <280180.c1886245394@nixpkgs.nixlore.dev>
In-Reply-To: <280180@nixpkgs.nixlore.dev>
References: <280180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280180#issuecomment-1886245394
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be intentional, as there is no open-source equivalent of `ibtool`. See also #45634.

https://github.com/NixOS/nixpkgs/blob/65f2493611298b2349c51221e597f507b456f0d6/pkgs/tools/graphics/vulkan-tools/default.nix#L87-L91
