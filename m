From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: 4.42.120 -> 4.44.59
Date: Wed, 07 May 2025 13:20:03 +0000
Message-ID: <404906.c2858574667@nixpkgs.nixlore.dev>
In-Reply-To: <404906@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906#issuecomment-2858574667
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that the download link for `4.44.59` on `x86_64-linux` exists already: https://downloads.slack-edge.com/desktop-releases/linux/x64/4.44.59/slack-desktop-4.44.59-amd64.deb. Do you want to test it out? That way the versions don't diverge.

I also wish for something like `makeWrapper ... $out/bin/slack` exists on darwin so something like `nix run github:tobim/nixpkgs/pkgs/slack-updates#slack` can run correctly.
