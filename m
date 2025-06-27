From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctz: unbreak on darwin
Date: Fri, 27 Jun 2025 07:26:33 +0000
Message-ID: <420453.c3011999015@nixpkgs.nixlore.dev>
In-Reply-To: <420453@nixpkgs.nixlore.dev>
References: <420453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420453#issuecomment-3011999015
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework CoreFoundation";` could fix the package?
