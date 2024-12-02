From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 24.11 - Unable to access tty when `xserver.videoDrivers = ["nvidia"]`specified
Date: Mon, 02 Dec 2024 14:53:11 +0000
Message-ID: <361112.c2511754883@nixpkgs.nixlore.dev>
In-Reply-To: <361112@nixpkgs.nixlore.dev>
References: <361112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361112#issuecomment-2511754883
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really using nvidia for years, but I noticed your `modesetting` option and the description isn't encouraging:
> This is not enabled by default because it is not officially supported by NVIDIA and would not work with SLI
