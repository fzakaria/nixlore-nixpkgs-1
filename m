From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.tumbler, xfce.ristretto: enable JXL and WebP support
Date: Sun, 08 Sep 2024 16:28:20 +0000
Message-ID: <340472.c2336744894@nixpkgs.nixlore.dev>
In-Reply-To: <340472@nixpkgs.nixlore.dev>
References: <340472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340472#issuecomment-2336744894
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> other programs might show inaccurate colors (e.g. GIMP with https://jpeg.org/images/jpegxl-home.jxl)

My `jxlinfo jpegxl-home.jxl` run shows `Color space: RGB, D65, Rec.2100 primaries, PQ transfer function, rendering intent: Perceptual` instead of `... sRGB primaries ...`. so my quick guess is if you are using the GIMP built in sRGB color profile it can likely show different colors :thinking:
