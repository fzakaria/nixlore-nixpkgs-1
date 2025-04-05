From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock,swaybg: fix svg support
Date: Sat, 05 Apr 2025 18:09:02 +0000
Message-ID: <378270.c2781023650@nixpkgs.nixlore.dev>
In-Reply-To: <378270@nixpkgs.nixlore.dev>
References: <378270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378270#issuecomment-2781023650
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we could hardcode it to `[ libheif.out libjxl librsvg webp-pixbuf-loader ];`, I think that's all of them.
