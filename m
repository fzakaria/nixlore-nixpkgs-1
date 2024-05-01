From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Wed, 01 May 2024 19:15:52 +0000
Message-ID: <300797.c2088956037@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2088956037
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi @marsam Why does this remove the manpath fix?
https://github.com/NixOS/nixpkgs/pull/300797/files#diff-3ba2ce83a72b6085a66e9971f4b5187c53b36fece5a7720ac968219d1b4657b2L21

I don't know if I'm dong something (else) wrong, but this breaks using `nix-shell -p man-pages`.

Please fix.

If it's appropriate to fix, it would be good to add the same fix to man-pages-posix and linux-manual as well.
