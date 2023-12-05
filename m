From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Tue, 05 Dec 2023 22:50:12 +0000
Message-ID: <271473.c1841755533@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-1841755533
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zstd` is only a build dependency on arch(and others) and it's not in the pc file therefore it's not necessary to propagate it
