From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Thu, 23 Nov 2023 03:59:04 +0000
Message-ID: <269005.c1823794278@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#issuecomment-1823794278
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`by-name` uses `package.nix`, not `default.nix`; the old files need to be removed as well.

Additionally the feedback about SRI hash is still to be addressed, as well as the whitespace issues caught by CI
