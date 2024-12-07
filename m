From: "useranon350" <useranon350@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-settings: add libraries to runpath
Date: Sat, 07 Dec 2024 15:49:36 +0000
Message-ID: <318131.c2525219005@nixpkgs.nixlore.dev>
In-Reply-To: <318131@nixpkgs.nixlore.dev>
References: <318131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318131#issuecomment-2525219005
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would it be preferable to add libXv to the runtime dependencies to get rid of the manual ${libXv}/lib?
> 
> It would be best if the program works without manually configuring the runpath or similar.

With my changes, it works for me as a user without any need for manual runtime configuration. I am referring to the pre-existing libXv rpath, which is set by directly adding the libXv folder to the rpath config in the package config rather than using the macro to calculate the runpath for runtime dependencies automatically.

I'm not sure which sense of manually configuring the runpath you are referring too. (I should probably have picked a less ambiguous word than manual in my original comment, lol.)
