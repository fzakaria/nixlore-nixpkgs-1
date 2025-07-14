From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/windowManager.*: remove with lib, add package option
Date: Mon, 14 Jul 2025 18:49:59 +0000
Message-ID: <406398.c3070616574@nixpkgs.nixlore.dev>
In-Reply-To: <406398@nixpkgs.nixlore.dev>
References: <406398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406398#issuecomment-3070616574
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to comment that I had read somewhere that not all nixos modules should have package options, because one can always use overlays. I couldn't find it... and then learned about #371513. Seems it's flipped now, still wanted to post my finding here.
