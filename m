From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sane-frontends
Date: Sun, 29 Dec 2024 15:40:23 +0000
Message-ID: <369155.c2564762223@nixpkgs.nixlore.dev>
In-Reply-To: <369155@nixpkgs.nixlore.dev>
References: <369155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369155#issuecomment-2564762223
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build when including the linked patch and setting `  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";` but I think this should be fixed upstream ideally..
