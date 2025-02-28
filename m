From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.lualine-nvim: init
Date: Fri, 28 Feb 2025 10:29:10 +0000
Message-ID: <382668.c2690289046@nixpkgs.nixlore.dev>
In-Reply-To: <382668@nixpkgs.nixlore.dev>
References: <382668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382668#issuecomment-2690289046
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with @toastal, I had to hunt down why my configuration started including `nvim-web-devicons` (which "broke" `oil.nvim` because I do _not_ use a patched font and don't _want_ icons displayed).
