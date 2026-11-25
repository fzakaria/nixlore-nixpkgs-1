From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Wed, 25 Nov 2026 16:17:18 +0000
Message-ID: <334195.c7167756363@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-7167756363
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we can either use pkgconf xor rewrite to absolute paths. Or patch pkgconf to use absolute paths again, but that seems not ideal.
