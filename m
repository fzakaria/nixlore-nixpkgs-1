From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral-gui: fix crash on wayland by using `qtwayland` and `qt6.callPackage`
Date: Wed, 22 Nov 2023 22:29:53 +0000
Message-ID: <268978.c1823586174@nixpkgs.nixlore.dev>
In-Reply-To: <268978@nixpkgs.nixlore.dev>
References: <268978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268978#issuecomment-1823586174
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not have a dropbox account to test with, but at least launches on wayland and looks fine.

Result of `nixpkgs-review pr 268978` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- maestral-gui
- maestral-gui.dist
