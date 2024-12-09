From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add randomHash helper
Date: Mon, 09 Dec 2024 10:07:36 +0000
Message-ID: <362599.c2527477791@nixpkgs.nixlore.dev>
In-Reply-To: <362599@nixpkgs.nixlore.dev>
References: <362599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362599#issuecomment-2527477791
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer keeping it simpler without arrays, you can do `lib.fakeHash' "${pname}-${platform}"` instead. And we can't have `lib` depend on `pkgs`, though `pkgs.fakeHash` could.
