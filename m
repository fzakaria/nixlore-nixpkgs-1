From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: add support for PCL
Date: Wed, 23 Apr 2025 13:21:50 +0000
Message-ID: <398393.c2824288288@nixpkgs.nixlore.dev>
In-Reply-To: <398393@nixpkgs.nixlore.dev>
References: <398393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398393#issuecomment-2824288288
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srounce sorry, I'm a bit confused. What do you want the new PR to do? **This** PR adds libpcl support to FreeCAD. Earlier you were suggesting to break out a package variant. But, if the build time or binary size cost isn't high by adding it then I'd prefer to add it by default, like in this PR.

Maybe this other/new PR you're talking about would look to add support to FreeCAD 1.0.0. But, I mentioned above that this is annoying since the required version of PCL was never packaged for NixOS and I want to avoid a potential rabbit hole.
