From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/common/x11.nix: Fix IceWM theme
Date: Fri, 16 May 2025 21:37:09 +0000
Message-ID: <406765.c2887718064@nixpkgs.nixlore.dev>
In-Reply-To: <406765@nixpkgs.nixlore.dev>
References: <406765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406765#issuecomment-2887718064
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since these files have basically no activity, and neither `icewm` nor the IceWM module have a maintainer, here's the next best thing:

@Yarny0, you're the last human to have touched the `icewm` package, and you submitted/reviewed bumps from 3.7.0 up to 3.7.4. Do you feel confident enough in module & VM test stuff to give this a review?
