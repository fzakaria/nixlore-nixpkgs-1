From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: inherit lua & node packages before overrides
Date: Sun, 23 Mar 2025 16:59:43 +0000
Message-ID: <390702.c2746312475@nixpkgs.nixlore.dev>
In-Reply-To: <390702@nixpkgs.nixlore.dev>
References: <390702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390702#issuecomment-2746312475
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would be neat if we could remove those overrides before release or alternatively move them to extra.nix ?
There would be no need for `# NOTE: this overrides a luaPackages-based plugin` anymore as it would be obvious ?!
