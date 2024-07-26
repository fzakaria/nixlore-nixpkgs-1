From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: Fix 'disallowedRequisites' error
Date: Fri, 26 Jul 2024 21:04:23 +0000
Message-ID: <330026.c2253504006@nixpkgs.nixlore.dev>
In-Reply-To: <330026@nixpkgs.nixlore.dev>
References: <330026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330026#issuecomment-2253504006
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright if that's the case https://github.com/NixOS/nixpkgs/commit/eedc7c098d7baeb03da5e610f429704852431770 should work, i'm not sure on the exact correct nix version i believe it's 2.18 that `outputChecks.<output>.disallowedReferences` was added but i'm not entirely sure
