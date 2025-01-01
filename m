From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: givaro (dependency of sage)
Date: Wed, 01 Jan 2025 08:47:17 +0000
Message-ID: <369884.c2566912862@nixpkgs.nixlore.dev>
In-Reply-To: <369884@nixpkgs.nixlore.dev>
References: <369884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369884#issuecomment-2566912862
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

givaro  builds for me after applying this commit https://github.com/linbox-team/givaro/commit/b0cf33e1d4437530c7e4b3db90b6c80057a7f2f3 for gcc-14 and then clang-19 also needs https://github.com/linbox-team/givaro/commit/a18baf5227d4f3e81a50850fe98e0d954eaa3ddb
