From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `nixpkgsFlake.lib.lib`
Date: Sun, 27 Apr 2025 14:04:53 +0000
Message-ID: <398332.c2833475728@nixpkgs.nixlore.dev>
In-Reply-To: <398332@nixpkgs.nixlore.dev>
References: <398332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398332#issuecomment-2833475728
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative idea: maybe recognizing `lib` as a "known but unchecked" flake attribute was a mistake and all flakes should use a different attribute name, `library` if possible. Nixpkgs would then have
- `lib` (soft deprecated?),
- `library.lib`,
- `library.nixos` (current `lib.nixos`),
- `library.nixpkgs` (https://github.com/NixOS/nixpkgs/pull/402298).

(or `libraries`, or `libs`)
