From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Haskell packages documentation only if documentation.doc.enable is set
Date: Tue, 09 Jul 2024 02:18:23 +0000
Message-ID: <316768.c2216263601@nixpkgs.nixlore.dev>
In-Reply-To: <316768@nixpkgs.nixlore.dev>
References: <316768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316768#issuecomment-2216263601
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iblech Could you explain more what your local setup looks like?

`documentation.doc.enable` (I think) is a NixOS option, while `ghcWithPackages` is a function within Nixpkgs.  They are not related at all.  Calls to `ghcWithPackages` won't be able to see your NixOS options.
