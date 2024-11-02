From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.opensearch-py: disable broken tests
Date: Sat, 02 Nov 2024 04:31:49 +0000
Message-ID: <352871.c2452856086@nixpkgs.nixlore.dev>
In-Reply-To: <352871@nixpkgs.nixlore.dev>
References: <352871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352871#issuecomment-2452856086
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe these tests can likely also be fixed by applying https://github.com/opensearch-project/opensearch-py/commit/0ccd4173cc49b8e15d2c2f1a5fa7459f6e390a86 from upstream.
