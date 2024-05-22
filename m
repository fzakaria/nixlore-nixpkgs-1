From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 14:01:44 +0000
Message-ID: <312268.c2124879279@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2124879279
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For fonts, it's very likely we just need to enable `fonts.fontconfig.cache32Bit` and Steam will work automagically with system fonts.

This doesn't work for me.

![image](https://github.com/NixOS/nixpkgs/assets/848000/74875af7-8a15-40ec-823a-f0c891637790)

Feel free to check https://store.steampowered.com/app/1647250/KUUKIYOMI_3_Consider_It_More_and_More__Father_to_Son/ as an example.

If I use both `fonts.fontconfig.cache32Bit` _and_ add `config.fonts.packages` to `extraPkgs`, it's the same as simply adding `config.fonts.packages` to `extraPkgs`, i.e. fontconfig is still ignored.
