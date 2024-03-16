From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtsvg: add mingw support
Date: Sat, 16 Mar 2024 18:33:57 +0000
Message-ID: <296184.r1941294678@nixpkgs.nixlore.dev>
In-Reply-To: <296184@nixpkgs.nixlore.dev>
References: <296184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296184#pullrequestreview-1941294678
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`libwebp` and `libmng` all builds fine on mingw, only `jasper` lacks cross compilation support.
