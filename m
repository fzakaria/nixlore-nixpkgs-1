From: "eric-hansen" <eric-hansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 11:25:54 +0000
Message-ID: <286522.c1973015515@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1973015515
X-GitHub-Login: eric-hansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that.

Not sure if this is related or not, but I'm not able to type in Hangul via https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix

Before updating to KDE 6 it worked fine, but now when I switch to the hangul input method, the little tooltip popup says it's not available.  Even though I do have that addon installed and I see it in the addons section of input method.

I don't see anything specific in the nix file related to qt or KDE versioning, so it should be agnostic but I just find it odd this is happening in KDE 6.

So the new build you did works in that I can now view the input method, but w/ Fcitx5 wayland enabled I can't type in Korean (it just converts to English).  I have changed the layout to match Korean too but that doesn't change the result.
