From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gittyup: "Open repository" not working in KDE Plasma 6
Date: Fri, 15 Mar 2024 06:18:53 +0000
Message-ID: <295814.c1999012934@nixpkgs.nixlore.dev>
In-Reply-To: <295814@nixpkgs.nixlore.dev>
References: <295814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295814#issuecomment-1999012934
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are those Qt5 apps? They probably need to have kio (and maybe also kio-extras) added as a dependency.
