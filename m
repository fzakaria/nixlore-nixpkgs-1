From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Floorp PWA desktop files assume floorp is installed to /usr/bin
Date: Sat, 15 Jun 2024 21:57:02 +0000
Message-ID: <314115.c2170937090@nixpkgs.nixlore.dev>
In-Reply-To: <314115@nixpkgs.nixlore.dev>
References: <314115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314115#issuecomment-2170937090
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@christoph-heiss
Hello! I don't have experience maintaining and modifying large packages like Firefox (floorp), and I currently don't have much free time. However, I've discovered how floorp generates the .desktop file for PWA applications:

https://github.com/Floorp-Projects/Floorp-core/blob/2a5754a557f69bb4a68cec00f650ec47004c7057/browser/base/content/modules/ssb/LinuxSupport.mjs#L47

Maybe it will be helpful to you.
