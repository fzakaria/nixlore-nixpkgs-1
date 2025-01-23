From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Thu, 23 Jan 2025 09:21:07 +0000
Message-ID: <343456.c2609284017@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2609284017
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @adam248 for sharing that information and linking that upstream PR. Upstream vendors their own KDDockWidgets along with a few more packages, see https://github.com/musescore/MuseScore/issues/11572#issuecomment-1773742874 . Our Qt 6.5+ is simply not compatible with their KDDocWidgets...
