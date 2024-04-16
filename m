From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Tue, 16 Apr 2024 20:28:57 +0000
Message-ID: <304352.c2059871829@nixpkgs.nixlore.dev>
In-Reply-To: <304352@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#issuecomment-2059871829
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or `drv: let old = drv; in overrideCabal { disallowedRequisites = [ old.passthru.compiler ]; } old` should also work?
