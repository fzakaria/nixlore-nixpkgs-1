From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 16:03:58 +0000
Message-ID: <409110.r2854796444@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#pullrequestreview-2854796444
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very much in favor of this change, but it's a complete PITA to test it. @oxij made a stab at this in https://github.com/NixOS/nixpkgs/pull/391262 and I found it really hard to review -- I had to basically test all the users through `nix-build --check whatever.src`.

I'd appreciate pointers toward a smarter way to test this.
