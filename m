From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2023.20240114 -> 2023-final
Date: Sun, 17 Mar 2024 12:10:27 +0000
Message-ID: <296453.c2002433993@nixpkgs.nixlore.dev>
In-Reply-To: <296453@nixpkgs.nixlore.dev>
References: <296453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296453#issuecomment-2002433993
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this dependency supposed to be used in all cases or does some specific functionality need checking?

The fact that it compiles should be enough, but for proper testing, you should be able to run `asy -f v3d` and create a `.v3d` file. Otherwise, asymptote will error out with 'XDR write support not enabled'. Not sure how to check that the V3D file is valid, though.
