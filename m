From: "isti115" <isti115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM not localized when using Plasma 6
Date: Mon, 26 Aug 2024 11:22:12 +0000
Message-ID: <321520.c2309969556@nixpkgs.nixlore.dev>
In-Reply-To: <321520@nixpkgs.nixlore.dev>
References: <321520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321520#issuecomment-2309969556
X-GitHub-Login: isti115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this may or may not be related to this issue, but instead of potentially creating a duplicate, I thought that first I'd mention it here, that as far as I can tell, the variables provided through the `GreeterEnvironment` configuration parameter should be separated by commas, not spaces, so this line seems to be incorrect. There might be a similar reason, why `SDDM` doesn't get the correct locale.
https://github.com/NixOS/nixpkgs/blob/33895f7dbd752469ac4d7fdc7d203980f593976e/nixos/modules/services/display-managers/sddm.nix#L47
