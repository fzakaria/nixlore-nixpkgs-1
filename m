From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix rarely occurring tar.xz decompression issues
Date: Fri, 09 Feb 2024 16:33:00 +0000
Message-ID: <286721.r1872788885@nixpkgs.nixlore.dev>
In-Reply-To: <286721@nixpkgs.nixlore.dev>
References: <286721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286721#pullrequestreview-1872788885
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change makes sense to me. Worth backporting this to `23.11` as well? I'm constantly running into this issue when cross-compiling.

Reviewed-by: szlend <szlend@users.noreply.github.com>
