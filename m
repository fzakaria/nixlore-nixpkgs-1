From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Fri, 28 Feb 2025 09:16:40 +0000
Message-ID: <374246.c2690129474@nixpkgs.nixlore.dev>
In-Reply-To: <374246@nixpkgs.nixlore.dev>
References: <374246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374246#issuecomment-2690129474
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this bump the gapi module is gone, any idea?

I've noticed it as well in #375774. @mweinelt did you bisect to confirm that this specific commit did it? It could be an unrelated change...
