From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Mon, 24 Feb 2025 15:29:57 +0000
Message-ID: <373248.c2678815820@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#issuecomment-2678815820
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * [ ]   python312Packages.multiscale-spatial-image
> 
> I can't find an upstream issue for that. Mind opening one?

Done, also for tifffile, and updated the top comment of the PR. Also, I pushed a few more commits related to the main topic of the PR. I also added there `reproject` which is another direct dependency of `zarr`.
