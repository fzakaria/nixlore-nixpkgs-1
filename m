From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Fri, 29 Nov 2024 14:31:32 +0000
Message-ID: <343456.c2507932072@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2507932072
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the upstream fix seems to be taking a while, does anyone have a workaround to make it work? I can get the mixer showing in the version from `nixos-23.11`, but that refuses to open the document I'm working on because it was saved with a newer version. Would overriding the `qtdeclarative` dependency to set it to an older one be enough?

EDIT: Couldn't get it working when compiling against old versions of QT6, so my workaround is to simply `appimage-run` the AppImage release for now.
