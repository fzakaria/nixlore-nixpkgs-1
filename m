From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtoxcore: 0.2.18 -> 0.2.19
Date: Tue, 02 Apr 2024 09:41:10 +0000
Message-ID: <299633.c2031537177@nixpkgs.nixlore.dev>
In-Reply-To: <299633@nixpkgs.nixlore.dev>
References: <299633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299633#issuecomment-2031537177
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why has `meta.platforms` been removed? There is now the label `8.has: clean-up`, Hydra won't build this on aarch64-linux.

I removed it because hydra will build toxic thus implicitly build libtoxcore.
