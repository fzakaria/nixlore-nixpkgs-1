From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: dont set "plasma" to `services.xserver.displayManager.defaultSession`
Date: Tue, 27 Feb 2024 15:01:03 +0000
Message-ID: <291507.c1966747384@nixpkgs.nixlore.dev>
In-Reply-To: <291507@nixpkgs.nixlore.dev>
References: <291507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291507#issuecomment-1966747384
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your attention.
I come with this idea because I found that `services.xserver.displayManager.defaultSession` is set to plasma(x11) as long as I enable plasma desktop. So I have to choose another session every time when sddm choose plasma(x11) as default, which is quite annoying.
After knowing 

> Plasma 5 Wayland is still buggy and not recommendable.

and https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-951426061, I found this is not a good idea, and I will close this.
