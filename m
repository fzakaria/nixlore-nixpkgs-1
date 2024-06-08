From: "dianqk" <dianqk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 12:00:21 +0000
Message-ID: <314268.c2156006429@nixpkgs.nixlore.dev>
In-Reply-To: <314268@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#issuecomment-2156006429
X-GitHub-Login: dianqk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that `doCheck` fails on CI. Would this affect the i686 build after merging? Perhaps the host for this CI is i686?
