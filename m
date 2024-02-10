From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: siege
Date: Sat, 10 Feb 2024 14:25:09 +0000
Message-ID: <286775.c1937019784@nixpkgs.nixlore.dev>
In-Reply-To: <286775@nixpkgs.nixlore.dev>
References: <286775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286775#issuecomment-1937019784
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/darwin-maintainers does it look like some known common issue?

Try `env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion";`
