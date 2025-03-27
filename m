From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: rename nvimSkipModule into nvimSkipModules
Date: Thu, 27 Mar 2025 15:34:04 +0000
Message-ID: <393379.c2758493839@nixpkgs.nixlore.dev>
In-Reply-To: <393379@nixpkgs.nixlore.dev>
References: <393379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393379#issuecomment-2758493839
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review seems ok so far (built 1k plugins). Ty for reviews. I hope we can convert the check at build time by allowing `buildVimPlugin` to accept the finalAttrs pattern but until someone can do it, let's merge this to make sure the interface is correct.
