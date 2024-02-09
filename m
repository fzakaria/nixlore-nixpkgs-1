From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 5.6.0 -> 5.12.1
Date: Fri, 09 Feb 2024 22:35:36 +0000
Message-ID: <287590.r1873290126@nixpkgs.nixlore.dev>
In-Reply-To: <287590@nixpkgs.nixlore.dev>
References: <287590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287590#pullrequestreview-1873290126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please repackage using `buildNpmPackage`. You can copy what I did in https://github.com/NixOS/nixpkgs/pull/285146#issuecomment-1930725547
