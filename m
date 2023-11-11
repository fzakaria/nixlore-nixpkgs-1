From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: set NIX_LDFLAGS at the top level
Date: Sat, 11 Nov 2023 15:57:51 +0000
Message-ID: <266878.c1806851288@nixpkgs.nixlore.dev>
In-Reply-To: <266878@nixpkgs.nixlore.dev>
References: <266878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266878#issuecomment-1806851288
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It’s ready now. I confirmed the same rebuilds are happening with and without this PR using b8b231f704b6bb8604d677df7a13ab2da50ebf16 as the base, so this PR isn’t the cause of the rebuilds I saw.
