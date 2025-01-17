From: "chandradeepdey" <chandradeepdey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vscoq-language-server: 2.1.7 -> 2.2.1
Date: Fri, 17 Jan 2025 20:40:16 +0000
Message-ID: <350287.c2599153470@nixpkgs.nixlore.dev>
In-Reply-To: <350287@nixpkgs.nixlore.dev>
References: <350287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350287#issuecomment-2599153470
X-GitHub-Login: chandradeepdey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cu1ch3n yes, those lines need updates too. vscoq-language-server version needs to match the VSCoq extension version, so it should always be the latest version. Currently installing Coq 8.18.0 and this package causes VSCoq to not work (unless downgraded).

Sorry for not opening a new issue, I currently don't have access to a working Nix installation.
