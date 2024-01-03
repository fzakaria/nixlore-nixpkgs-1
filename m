From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencomposite: unstable-2023-09-11 -> unstable-2023-12-28
Date: Wed, 03 Jan 2024 18:24:57 +0000
Message-ID: <274529.c1875786664@nixpkgs.nixlore.dev>
In-Reply-To: <274529@nixpkgs.nixlore.dev>
References: <274529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274529#issuecomment-1875786664
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After some testing, I can confirm this problem. I tried to get a backtrace, and it seems to occur in Monado, specifically in some Vulkan code ...

Welp. Good thing that I set up `nixpkgs-xr` :D

Looks like one of the many Monado commits on January 2nd fixed OpenComposite on NixOS.

I have updated my Monado bump accordingly: https://github.com/NixOS/nixpkgs/pull/274526
