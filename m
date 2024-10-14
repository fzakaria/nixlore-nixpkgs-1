From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: add libmpg123 to the environment
Date: Mon, 14 Oct 2024 21:37:49 +0000
Message-ID: <347824.c2412384242@nixpkgs.nixlore.dev>
In-Reply-To: <347824@nixpkgs.nixlore.dev>
References: <347824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347824#issuecomment-2412384242
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/258852#issuecomment-2193687035 seems like an interesting solution, requiring some manual input from users but perhaps the best approach long-term.

I agree. I was unaware until now that appimage-run already has an extraPackages argument to override. I'll open a PR to create an extraPackages option in the module.
