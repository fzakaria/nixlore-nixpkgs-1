From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: 1.0.20230411 -> 1.0.20240202
Date: Tue, 09 Jul 2024 14:21:11 +0000
Message-ID: <324595.c2217872153@nixpkgs.nixlore.dev>
In-Reply-To: <324595@nixpkgs.nixlore.dev>
References: <324595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324595#issuecomment-2217872153
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, upstream doesn't use cloudflare/zlib, they still use ningfei/zlib: https://github.com/rordenlab/dcm2niix/blob/aea081a97ba8c119e2ea1bdf49924a0088ec43fa/SuperBuild/External-CLOUDFLARE-ZLIB.cmake#L4
> 
> Also, I don't see any example of `DZLIB_IMPLEMENTATION=System` in their repository https://github.com/search?q=repo%3Arordenlab%2Fdcm2niix%20DZLIB_IMPLEMENTATION&type=code so hesitant to add that here.
> 
> Consider splitting the version upgrade into a separate PR so we can get that through quickly. Then we can look into the build system changes you're proposing in a separate PR.

@rbreslow version bump moved to #325860.
