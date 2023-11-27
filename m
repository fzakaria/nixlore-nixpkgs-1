From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Mon, 27 Nov 2023 08:20:28 +0000
Message-ID: <269345.c1827343591@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1827343591
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to still be having this on the Spotify client for some reason, I tested Brave as a another reference and no such issue. Is there going to be a wait until this fix is out for every application? Seems to be refusing to run over 60 FPS on my high refresh rate monitor for this reason as a side effect unfortunately, not a deal breaker but would be nice to see it fixed I guess. However, I acknowledge I had similar issue with Chromium and it not locking to my monitors refresh rate last time I used NixOS months ago, but regardless that seems fixed in Brave (could be updates, or either me switching to AMD in that time and not to mention I am using Wayland now but it's same in XOrg) and the error saying it can't locate OpenGL appears
