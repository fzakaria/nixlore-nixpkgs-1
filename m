From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.12.2 -> 0.13.0
Date: Sat, 18 May 2024 16:03:08 +0000
Message-ID: <312630.c2118867056@nixpkgs.nixlore.dev>
In-Reply-To: <312630@nixpkgs.nixlore.dev>
References: <312630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312630#issuecomment-2118867056
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey!

Thanks for your first PR, great initiative!
I'm inclined to merge this as-is since #311047 is merged, but it seems that the builds on Darwin archs are broken.

Could you investigate a bit? Or update `meta.platforms` accordingly?

Thanks!
