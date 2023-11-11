From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: webcord on nixos-23.05
Date: Sat, 11 Nov 2023 22:46:47 +0000
Message-ID: <266879.c1806936202@nixpkgs.nixlore.dev>
In-Reply-To: <266879@nixpkgs.nixlore.dev>
References: <266879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266879#issuecomment-1806936202
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it still works if you allow insecure packages.

Sorry for causing confusion by marking it as a build failure, it's the closest thing I could think of for "if you try to install it, it won't work".

23.11 is not out yet, so I suppose it's still worth it to fix this, should we just update electron or backport the updates from master?
