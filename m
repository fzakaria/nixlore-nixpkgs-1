From: "theory" <theory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgtap: 1.3.0 -> 1.3.1
Date: Sun, 04 Feb 2024 19:02:51 +0000
Message-ID: <276486.c1925882823@nixpkgs.nixlore.dev>
In-Reply-To: <276486@nixpkgs.nixlore.dev>
References: <276486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276486#issuecomment-1925882823
X-GitHub-Login: theory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I've just released v1.3.2, which removes the shared object library from pgTAP. You'll have to remove the `install -D src/pgtap.so -t $out/lib` line when you update the package. Apologies for the hassle.
