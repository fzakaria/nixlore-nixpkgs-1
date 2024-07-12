From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Fri, 12 Jul 2024 05:53:23 +0000
Message-ID: <326249.c2224781928@nixpkgs.nixlore.dev>
In-Reply-To: <326249@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#issuecomment-2224781928
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I was basing the wording off [this comment](
https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2201100218), which states that:
> Bisect says https://github.com/NixOS/nixpkgs/commit/0626ef812400f2653a56674d293e4749a7dddc8c texinfo: refactor broke ffmpeg_4 build on staging as:
