From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: refactor custom busted nlua checkPhases; {busted, nlua}: add meta.mainProgram
Date: Sun, 17 Nov 2024 17:06:50 +0000
Message-ID: <356736.c2481385607@nixpkgs.nixlore.dev>
In-Reply-To: <356736@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736#issuecomment-2481385607
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah it's better to propagate rather than hardcoding paths which is more painful to work with IMO. 
if you dont like nativeCheckInputs, we can rename it to checkInputs. Not sure why it doesn't propagate though, happy to merge such a fix.
