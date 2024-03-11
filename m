From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ondsel: init at 2024.1.0
Date: Mon, 11 Mar 2024 09:48:54 +0000
Message-ID: <292995.c1988005379@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995#issuecomment-1988005379
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Branding stuff can be found here and needs to be applied separately: https://github.com/Ondsel-Development/freecad-feedstock

I don't know enough about conda to apply those steps to the nix package build. 
Maybe it's easier then to continue work on the PR based on the appimage since that one has everything setup?

It might be "just" a bit of branding, but the user experience and UI is completely different and defaults setup better, which is one of the main appeals of ondsel vs. freecad. 

If you have any pointers on how to apply the changes in the build of the package let me know.

I also asked @adrianinsaval over on discord, who seems to be doing the builds for the releases but haven't got any instructions on how to build ondsel from source correctly.
