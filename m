From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: use outputChecks
Date: Fri, 16 Aug 2024 06:49:16 +0000
Message-ID: <334915.c2292925896@nixpkgs.nixlore.dev>
In-Reply-To: <334915@nixpkgs.nixlore.dev>
References: <334915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334915#issuecomment-2292925896
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will trust you on this

See also the warning section at https://nix.dev/manual/nix/2.24/language/advanced-attributes#adv-attr-structuredAttrs

> just it would probably be best to target staging

I don't think that's necessary: it's mostly vimplugins being rebuilt.
