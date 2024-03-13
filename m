From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt6 syncthingtray on GNOME is broken
Date: Wed, 13 Mar 2024 06:34:17 +0000
Message-ID: <295345.c1993663926@nixpkgs.nixlore.dev>
In-Reply-To: <295345@nixpkgs.nixlore.dev>
References: <295345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295345#issuecomment-1993663926
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well good news. Seems the latest unstable release has a half broken but still half functioning version again. Only problem left is the icon and that it doesn't use the built-in context menu: 
![image](https://github.com/NixOS/nixpkgs/assets/89387771/22d66fa1-5b13-403d-89ce-1a38d4b3753e)
For the icon, there was actually an SVG library that [was added](https://github.com/NixOS/nixpkgs/commit/606c879892ba68d784f671ebef5f84c7e6e24c6a#diff-da9c15d5d5d935229973ed064ad8e32cbf83bf83aa85458ef37e1322050cf737R5) during the upgrade. I'll see if I can reproduce it on a VM if I can't solve it from here.
