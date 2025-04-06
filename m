From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 10:05:34 +0000
Message-ID: <395817.c2781342746@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781342746
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re problems with the PR:

The non-XWayland tests I introduced in #396506 all pass successfully. And that's the `cosmic-comp` package with `useXWayland` set to `false`. So we are good to go (other than the minor nit about removing the `xwayland` package from the inputs).
