From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: fix build
Date: Thu, 16 May 2024 11:11:18 +0000
Message-ID: <312020.r2060398646@nixpkgs.nixlore.dev>
In-Reply-To: <312020@nixpkgs.nixlore.dev>
References: <312020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312020#pullrequestreview-2060398646
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `udev` is necessary for Controller support, but I can't test it. As for `xorg.libXxf86vm`, my game ran fine without it, but it's probably fine to keep.

However, I think that a few improvements can still be made:
