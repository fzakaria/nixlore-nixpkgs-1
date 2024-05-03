From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: move out of xserver
Date: Fri, 03 May 2024 09:46:06 +0000
Message-ID: <304902.c2092666613@nixpkgs.nixlore.dev>
In-Reply-To: <304902@nixpkgs.nixlore.dev>
References: <304902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304902#issuecomment-2092666613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting this will be a big mess. We can just move the remaining xorg stuff into lib.mkIf or move it into xserver
