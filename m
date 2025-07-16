From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Wed, 16 Jul 2025 18:23:58 +0000
Message-ID: <419149.c3079782320@nixpkgs.nixlore.dev>
In-Reply-To: <419149@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#issuecomment-3079782320
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- changed `''${SEARX_SECRET_KEY}` to `$SEARX_SECRET_KEY` as suggested by @rnhmjoj 
- added an example in the release notes to change `@SEARX_SECRET_KEY@` to `$SEARX_SECRET_KEY` as suggested by @SuperSandro2000
