From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Sat, 30 Mar 2024 21:01:41 +0000
Message-ID: <294347.c2028467884@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2028467884
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these packages may as well be setting `src = if builtins.currentSystem == "aarch64-linux" then abort "someerror" else realsrc`
