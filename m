From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.38 -> 2.0
Date: Sat, 04 Nov 2023 19:25:34 +0000
Message-ID: <265362.c1793534538@nixpkgs.nixlore.dev>
In-Reply-To: <265362@nixpkgs.nixlore.dev>
References: <265362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265362#issuecomment-1793534538
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Makes sense. We could disable `test_sidebar` based on `stdenv.isDarwin`. Will push an attempt at this shortly - which should probably be squashed later.

~~Ideally we would also check if we're on a headless environment like ofborg or Hydra, and only disable the test if both conditions are true. I still need to look up if there are existing facilities that make this easy to do.~~ That would be impure.
