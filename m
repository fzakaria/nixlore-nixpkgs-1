From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update papers, fix libspelling to have gktsourceview5 in propagatedBuildInputs
Date: Fri, 22 Aug 2025 17:05:39 +0000
Message-ID: <406778.c3215034932@nixpkgs.nixlore.dev>
In-Reply-To: <406778@nixpkgs.nixlore.dev>
References: <406778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406778#issuecomment-3215034932
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV Could you please add a `papers` package without `nautilus`? It is a huge dependency but compiling locally without it is even more prohibitive because `rustc` is required and close to a gigabyte.
