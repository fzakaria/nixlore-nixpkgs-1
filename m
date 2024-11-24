From: "BeiNacht" <BeiNacht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 lock-screen: virtual keyboard not working
Date: Sun, 24 Nov 2024 09:46:59 +0000
Message-ID: <303526.c2495894478@nixpkgs.nixlore.dev>
In-Reply-To: <303526@nixpkgs.nixlore.dev>
References: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526#issuecomment-2495894478
X-GitHub-Login: BeiNacht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have been fixed upstream a long time ago. Are you on 24.05?

24.05 and unstable. Have this problem at least since plasma6.

Installed maliit-keyboard aswell doenst works, cause was looking in KDE communities for a fix. Found this issue only yesterday. What i read was that `kdePackages.qtvirtualkeyboard` is used in sddm and this is installed by default
I wasnt also able to find any log which gives me informations. Any ideas?
