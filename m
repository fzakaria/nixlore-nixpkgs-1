From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_haskellPackages.xmonad-contrib_0.18.0_?= =?utf-8?q?=E2=86=92_0.18.1?=
Date: Mon, 09 Sep 2024 09:43:10 +0000
Message-ID: <340712.c2337636424@nixpkgs.nixlore.dev>
In-Reply-To: <340712@nixpkgs.nixlore.dev>
References: <340712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340712#issuecomment-2337636424
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xmonad-contrib` has a hard dependency on xmonad `>= 0.18`, so we won't be able to ship it as the default version since we inherit 0.17 from Stackage LTS. I expect you'll be able to use xmonad-contrib `>= 0.18.1` by using `haskellPackages.xmonad_0_18_0`, though.
