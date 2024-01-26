From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf-c: unstable-2023-07-08 -> 1.5.0
Date: Fri, 26 Jan 2024 13:29:07 +0000
Message-ID: <283783.c1912069425@nixpkgs.nixlore.dev>
In-Reply-To: <283783@nixpkgs.nixlore.dev>
References: <283783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283783#issuecomment-1912069425
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel like implementing the workaround in `protobuf-c`, instead we should make `unbound` use `pkg-config` to derive the correct flags to use. Can we postpone doing the output split until getting a fix?
