From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: fix most functionalities missing and dangling symlink
Date: Mon, 17 Feb 2025 22:45:02 +0000
Message-ID: <382261.c2664183939@nixpkgs.nixlore.dev>
In-Reply-To: <382261@nixpkgs.nixlore.dev>
References: <382261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382261#issuecomment-2664183939
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(and if you keep the hooks, you don't need to change the phase from `postInstall` to `postFixup`)
