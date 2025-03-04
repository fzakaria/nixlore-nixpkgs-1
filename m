From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.8.2 -> 4.9.5
Date: Tue, 04 Mar 2025 17:49:04 +0000
Message-ID: <384058.c2698456178@nixpkgs.nixlore.dev>
In-Reply-To: <384058@nixpkgs.nixlore.dev>
References: <384058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384058#issuecomment-2698456178
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR won't work as expected until [this upstream issue](https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/6) gets resolved. Because of it, the proton-vpn-api-core will try to generate a number of directories on a simple import.

Can we patch this until it's solved upstream?
