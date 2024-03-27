From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.withPackages: replace postBuild with install-tl like script
Date: Wed, 27 Mar 2024 21:27:40 +0000
Message-ID: <294826.c2024021243@nixpkgs.nixlore.dev>
In-Reply-To: <294826@nixpkgs.nixlore.dev>
References: <294826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294826#issuecomment-2024021243
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, local variable snafu fixed. I have added an improvement to the ConTeXt test and renamed some variables to make the code (marginally) clearer (which made me notice another bug!). Tests succeed on my machine, I checked this time.

@GrahamcOfBorg build tests.texlive
