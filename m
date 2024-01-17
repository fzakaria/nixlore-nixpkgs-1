From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.jdk8: mark broken for musl
Date: Wed, 17 Jan 2024 20:32:46 +0000
Message-ID: <281621.c1896644536@nixpkgs.nixlore.dev>
In-Reply-To: <281621@nixpkgs.nixlore.dev>
References: <281621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281621#issuecomment-1896644536
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsMusl.jdk8: mark broken for musl

I'm not sure if it makes sense to start marking everything as broken on musl that doesn't build. You are going to add _a lot of_ `broken = stdenv.isMusl` in that case...
