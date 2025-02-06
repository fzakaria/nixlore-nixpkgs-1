From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 06 Feb 2025 23:20:20 +0000
Message-ID: <355116.c2641335826@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#issuecomment-2641335826
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll work on trying to get a source build instead of this. If we still feel that this is valuable without extensions, then I can fix the small issues mentioned earlier and get this merged, but I think it's quite important to get extensions working, and as far as I can tell, that will probably require a source build to change build flags(plus source builds are better in general)
I'll fix the small issues so that people can use this branch, but I'll be focusing any efforts on a source build(which might take some time)
