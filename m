From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: 73.2 -> 74.2
Date: Sun, 02 Jun 2024 18:36:41 +0000
Message-ID: <290509.c2143981130@nixpkgs.nixlore.dev>
In-Reply-To: <290509@nixpkgs.nixlore.dev>
References: <290509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290509#issuecomment-2143981130
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure is LLVM timeout on staging (which is a stdenv dependency), this is not specific to this PR (and there is some work being done on ofBorg side to find a proper solution to this in the medium term)
