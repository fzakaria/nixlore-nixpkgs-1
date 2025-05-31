From: "mayjs" <mayjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: Incomplete photo export in darktable-cli without OpenCL
Date: Sat, 31 May 2025 13:47:55 +0000
Message-ID: <403954.c2925213265@nixpkgs.nixlore.dev>
In-Reply-To: <403954@nixpkgs.nixlore.dev>
References: <403954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403954#issuecomment-2925213265
X-GitHub-Login: mayjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, it turns out this is initialized to 1 by OpenCV:
https://github.com/darktable-org/darktable/issues/18127#issuecomment-2925210094

I still have no idea why this is different on NixOS though, but I think we can at least close this issues or maybe close this once a new darktable version is released?
