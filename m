From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtz: 0.5.3 -> 0.7.0
Date: Mon, 26 Aug 2024 19:25:59 +0000
Message-ID: <337471.c2310916667@nixpkgs.nixlore.dev>
In-Reply-To: <337471@nixpkgs.nixlore.dev>
References: <337471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337471#issuecomment-2310916667
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueltardieu, since no more nightly features are used, `env.RUSTC_BOOTSTRAP` can be removed (tested it builds without it)
