From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.8.2 -> 4.9.5
Date: Fri, 21 Feb 2025 22:13:16 +0000
Message-ID: <384058.c2675714782@nixpkgs.nixlore.dev>
In-Reply-To: <384058@nixpkgs.nixlore.dev>
References: <384058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384058#issuecomment-2675714782
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR won't work as expected until [this upstream issue](https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/6) gets resolved. Because of it, the proton-vpn-api-core will try to generate a number of directories on a simple import.
