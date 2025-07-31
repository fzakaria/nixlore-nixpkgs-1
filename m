From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plantuml: 0.8.0 -> 0.8.0-unstable-2022-12-28; fix build
Date: Thu, 31 Jul 2025 10:42:58 +0000
Message-ID: <418926.c3139432755@nixpkgs.nixlore.dev>
In-Reply-To: <418926@nixpkgs.nixlore.dev>
References: <418926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418926#issuecomment-3139432755
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this to fix conflicts (due to the removed `useFetchCargoVendor = true;` in 398b16e16cc688d8ffcf820d1ec50a55da44a108, and verified still builds.

Thanks for the PR!
