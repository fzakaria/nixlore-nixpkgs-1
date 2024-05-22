From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 14:06:50 +0000
Message-ID: <312268.c2124891458@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2124891458
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And adding the font to the fhsenv actually makes it work? Can you run `fc-match` in the fhsenv?

Adding the fonts to the fhsenv just make steam to pick up a lucky font , still not following font-config. It was discussed in https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046308403 . @CoelacanthusHex reports that steam follows font-config on her Arch Linux, that's sth. weird on NixOS......
