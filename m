From: "amethys7dev" <amethys7dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.generic: Self rpath prefix cannot handle spaces in $PWD
Date: Thu, 12 Jun 2025 00:41:06 +0000
Message-ID: <415892.c2964638894@nixpkgs.nixlore.dev>
In-Reply-To: <415892@nixpkgs.nixlore.dev>
References: <415892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415892#issuecomment-2964638894
X-GitHub-Login: amethys7dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `__structuredAttrs` actually do? Should that function be creating it as a bash array to begin with if that is enabled?
