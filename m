From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: cannot manipulate clipboard
Date: Sat, 12 Dec 2026 13:52:20 +0000
Message-ID: <597420.c7652761858@nixpkgs.nixlore.dev>
In-Reply-To: <597420@nixpkgs.nixlore.dev>
References: <597420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597420#issuecomment-7652761858
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@newAM Thank you for the research, It works for me on nixos-unstable on Niri as well. This patch has a potential to outlive the pull request for to pin the Electron 43 (since 43 will be deprecated soon). The real solution is that Joplin upgrades to latest electron, but seeing how long some other apps (eg: logseq) take their time, its probably not a straight forward fix.
