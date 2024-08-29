From: "71zenith" <71zenith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add missing fonttools dependency
Date: Thu, 29 Aug 2024 09:59:42 +0000
Message-ID: <337512.c2317210472@nixpkgs.nixlore.dev>
In-Reply-To: <337512@nixpkgs.nixlore.dev>
References: <337512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337512#issuecomment-2317210472
X-GitHub-Login: 71zenith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to "Change Selected font" and enter the font you have installed previously. Without fonttools, it would straight up fail stating it "It does not exist". 
With fonttools, you will be able to change the font given that you have gone through "install fonts" previously. Rest, if you want to see the font in action, you can try to remove all the other font and only keeping the one you installed.
