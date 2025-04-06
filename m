From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Sun, 06 Apr 2025 06:06:23 +0000
Message-ID: <373248.c2781241011@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#issuecomment-2781241011
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to:

- https://github.com/NixOS/nixpkgs/pull/396376

And due to the fact non of the upstream issues in dependent projects have had any progress, I decided to decouple the `numcodecs` update done here, to a separate PR:

- https://github.com/NixOS/nixpkgs/pull/396492

I also rebased this PR to fix the natural merge conflict due to #396376 .
