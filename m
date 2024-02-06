From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel regression: keyboard issue with 6.6.13 and higher
Date: Tue, 06 Feb 2024 23:29:47 +0000
Message-ID: <286044.c1930942788@nixpkgs.nixlore.dev>
In-Reply-To: <286044@nixpkgs.nixlore.dev>
References: <286044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286044#issuecomment-1930942788
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`  boot.kernelPackages = pkgs.pkgs.linuxPackages_6_5;` working for me, FWIW.
