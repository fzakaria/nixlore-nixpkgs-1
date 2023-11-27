From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Mon, 27 Nov 2023 21:22:19 +0000
Message-ID: <269345.c1828637215@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1828637215
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm on nixos-unstable and for me, beeper, element and slack (all electron apps) are still not rendering correctly. I guess their packages have to be updated? 🤔
> 
> I know for at least Element it should be fixed now. Can you try deleting `~/.config/*/GPUCache` to see if it's just a manifestation of #244742?

Didn't fix it in my case
