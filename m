From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 11:48:57 +0000
Message-ID: <288509.c1941313997@nixpkgs.nixlore.dev>
In-Reply-To: <288509@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#issuecomment-1941313997
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm does it still make such a difference when other 32-bit libs are already being evaluated like [hardware.pulseaudio.support32Bit](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=32bit)  or [hardware.opengl.driSupport32Bit](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=32bit) ?
