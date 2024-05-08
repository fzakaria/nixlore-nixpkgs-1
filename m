From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: fix cross compilation to musl
Date: Wed, 08 May 2024 14:25:54 +0000
Message-ID: <310050.c2100713858@nixpkgs.nixlore.dev>
In-Reply-To: <310050@nixpkgs.nixlore.dev>
References: <310050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310050#issuecomment-2100713858
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why musl? I assume musl test programs can run on a glibc buildPlatform.
