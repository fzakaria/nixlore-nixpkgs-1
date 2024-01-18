From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update meta.description to fit the guidelines
Date: Thu, 18 Jan 2024 15:43:20 +0000
Message-ID: <280534.c1898731124@nixpkgs.nixlore.dev>
In-Reply-To: <280534@nixpkgs.nixlore.dev>
References: <280534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280534#issuecomment-1898731124
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing `meta.description` caused it, because it's being used in the `makeDesktopItem` call, which produces the `.desktop` file that gets installed during the build.
