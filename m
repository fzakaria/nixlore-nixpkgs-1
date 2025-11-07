From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: clip exporter fails
Date: Fri, 07 Nov 2025 23:33:18 +0000
Message-ID: <404146.c3505376322@nixpkgs.nixlore.dev>
In-Reply-To: <404146@nixpkgs.nixlore.dev>
References: <404146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404146#issuecomment-3505376322
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [2025-11-08 00:21:31] libav: Hardware does not support image size 5120x1440 (constraints: width 64-4096 height 64-4096).

Is the issue here. Your screen is too big for your GPU to encode.
