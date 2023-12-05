From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.psycopg
Date: Tue, 05 Dec 2023 03:21:05 +0000
Message-ID: <271926.c1839935324@nixpkgs.nixlore.dev>
In-Reply-To: <271926@nixpkgs.nixlore.dev>
References: <271926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271926#issuecomment-1839935324
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't backport cleanly with `fetchpatch`. Let's check if we can get upstream to backport this to 3.1.x
