From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evremap: Only supports keys with fully alphabetic names
Date: Mon, 10 Mar 2025 12:38:51 +0000
Message-ID: <387975.c2710448842@nixpkgs.nixlore.dev>
In-Reply-To: <387975@nixpkgs.nixlore.dev>
References: <387975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387975#issuecomment-2710448842
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be upper, digit, or underscore.

https://github.com/ndesh26/evdev-rs/blob/8c0628511f537060d9602fb08bc62db446ffcc73/src/enums.rs#L319

That list also has entries starting with BTN, not just KEY.
