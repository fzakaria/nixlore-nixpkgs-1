From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation: improve preSwitchChecks
Date: Sun, 26 Jan 2025 00:02:38 +0000
Message-ID: <375961.c2614141793@nixpkgs.nixlore.dev>
In-Reply-To: <375961@nixpkgs.nixlore.dev>
References: <375961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375961#issuecomment-2614141793
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi I don't know much about content addressed derivations. Should we just relax the type to not enforce the path to be in the nix store?
