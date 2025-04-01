From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Tue, 01 Apr 2025 12:07:39 +0000
Message-ID: <377785.c2769144897@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2769144897
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we would need to wait for the GCC 14 update in #393857 and hope this fixes the segfault during the compilation. I am going to try this now.

So the same segfault happens with GCC 14 update from #393857 😢  - reported as https://github.com/pytorch/pytorch/issues/150174
