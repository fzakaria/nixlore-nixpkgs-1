From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix transitive weak-deps resolving
Date: Fri, 08 Aug 2025 08:23:53 +0000
Message-ID: <278602.c3166988113@nixpkgs.nixlore.dev>
In-Reply-To: <278602@nixpkgs.nixlore.dev>
References: <278602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278602#issuecomment-3166988113
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply.

I had a quick look and seems like `deps_map` doesn't specify what are weak deps and what are not

Can we instead generate closure from a Manifest.toml file? Much like lock files used in other languages?
