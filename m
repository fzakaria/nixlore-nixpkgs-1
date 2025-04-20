From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_image_2_0: drop
Date: Sun, 20 Apr 2025 14:16:30 +0000
Message-ID: <400338.c2817188945@nixpkgs.nixlore.dev>
In-Reply-To: <400338@nixpkgs.nixlore.dev>
References: <400338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400338#issuecomment-2817188945
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage i remember you having issues with pygame on darwin, re [pygame/pygame#4486](https://github.com/pygame/pygame/issues/4486) / #399467
> 
> While i don't expect this to fix itself, do you mind trying again with this PR? Probably won't work, but worth a shot.

Thanks for the heads up!
Unfortunately, I still get the same segfaults in some tests :/
