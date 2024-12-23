From: "SergioRibera" <SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Mon, 23 Dec 2024 21:44:33 +0000
Message-ID: <320146.c2560331085@nixpkgs.nixlore.dev>
In-Reply-To: <320146@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#issuecomment-2560331085
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst The search bar is activated with a flag `-s` and the copy is because of the `arboard` dependency, that's why it has the `-c` command to pass a custom copy command to it.

You may want to try running `simplemoji -s -x -c "xclip"`

What I am thinking is that the package may offer a very Nix way to configure these options and wrap the package.
