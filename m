From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.polars: 0.18.13 -> 0.19.12
Date: Tue, 31 Oct 2023 08:48:24 +0000
Message-ID: <264373.c1786763616@nixpkgs.nixlore.dev>
In-Reply-To: <264373@nixpkgs.nixlore.dev>
References: <264373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264373#issuecomment-1786763616
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested this, and verified the build on `aarch64-darwin` too.

We ran into some jemalloc-related issues when using it in a jupyter notebook, but that can probably be addressed in a followup.
