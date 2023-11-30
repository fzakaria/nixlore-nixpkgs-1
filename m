From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Enter C++ mode when -lc++ is passed
Date: Thu, 30 Nov 2023 10:24:20 +0000
Message-ID: <269694.c1833481187@nixpkgs.nixlore.dev>
In-Reply-To: <269694@nixpkgs.nixlore.dev>
References: <269694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269694#issuecomment-1833481187
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this ever necessary with gcc?

If not, could we make this behavior `isClang`-specific?
