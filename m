From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.1 system settings pages fail to load without kdePackages.kirigami
Date: Thu, 04 Jul 2024 05:59:40 +0000
Message-ID: <324364.c2208175198@nixpkgs.nixlore.dev>
In-Reply-To: <324364@nixpkgs.nixlore.dev>
References: <324364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324364#issuecomment-2208175198
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should definitely be included in the default Plasma install. Can you post your configuration?

Do you mean via module? If yes: it is added to the sddms extra packages https://github.com/NixOS/nixpkgs/blob/00d80d13810dbfea8ab4ed1009b09100cca86ba8/nixos/modules/services/desktop-managers/plasma6.nix#L255 , but beside that I can not ses it.


The plasma5 module does list it as required package in version 2 tho
https://github.com/NixOS/nixpkgs/blob/00d80d13810dbfea8ab4ed1009b09100cca86ba8/nixos/modules/services/x11/desktop-managers/plasma5.nix#L215
