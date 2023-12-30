From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: allow for user-provided (`.overrideAttrs`) out-of-tree patches to be passed to chromium-unwrapped
Date: Sat, 30 Dec 2023 02:53:32 +0000
Message-ID: <276884.c1872435027@nixpkgs.nixlore.dev>
In-Reply-To: <276884@nixpkgs.nixlore.dev>
References: <276884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276884#issuecomment-1872435027
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This came up frequently enough that I dumped some very minimal information here: [nixos.wiki/wiki/Chromium#Overriding_Chromium](https://wiki.nixos.org/wiki/Chromium#Overriding_Chromium)

From what I can tell, the way described there (using `chromium.mkDerivation`, shorthand for `chromium.passthru.mkDerivation`, mentioned in my original response) returns an `-unwrapped` version, not the properly wrapped one.
