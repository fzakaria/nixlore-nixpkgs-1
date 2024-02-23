From: "mjgallag" <mjgallag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: 0.6.7 -> 0.6.8
Date: Fri, 23 Feb 2024 18:46:38 +0000
Message-ID: <285970.c1961823639@nixpkgs.nixlore.dev>
In-Reply-To: <285970@nixpkgs.nixlore.dev>
References: <285970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285970#issuecomment-1961823639
X-GitHub-Login: mjgallag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`0.6.8` doesn't work for me on `aarch64-darwin` and I had a friend try on `aarch64-darwin` and it doesn't work there either but `0.6.7` works on both. `colima start` succeeds but `docker ps` returns `error during connect: Get "http://%2FUsers%2FMike%2F.colima%2Fdefault%2Fdocker.sock/v1.24/containers/json": EOF`.

`0.6.8` works on Homebrew.
