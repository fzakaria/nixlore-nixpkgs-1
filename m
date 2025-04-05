From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sat, 05 Apr 2025 17:00:32 +0000
Message-ID: <395817.c2780961022@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2780961022
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant was, if xwayland support can be enabled by adding the `xwayland`package to $PATH, then there's no need of a toggle in the `cosmic-comp` package itself. _If_ that's true, we should actually remove the `useXWayland` function argument in `cosmic-comp` (and it's uses). Build `cosmic-comp` without any xwayland support at all.
