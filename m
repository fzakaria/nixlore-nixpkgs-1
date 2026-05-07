From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: apple-color-emoji
Date: Thu, 07 May 2026 13:11:53 +0000
Message-ID: <261100.c4397406716@nixpkgs.nixlore.dev>
In-Reply-To: <261100@nixpkgs.nixlore.dev>
References: <261100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261100#issuecomment-4397406716
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `npins` for that.
Or really, end users can just use `npins` in their own config without a need for an extra flake input 🤷 
The package could be simply using `nativeBuildInputs = [ installFonts ];` as well: https://github.com/nixos/nixpkgs/blob/master/pkgs/build-support/setup-hooks/install-fonts.sh
