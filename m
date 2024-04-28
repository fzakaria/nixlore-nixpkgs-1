From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix linkOpenSSL=false by linking libxcrypt
Date: Sun, 28 Apr 2024 13:24:36 +0000
Message-ID: <307464.c2081484345@nixpkgs.nixlore.dev>
In-Reply-To: <307464@nixpkgs.nixlore.dev>
References: <307464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307464#issuecomment-2081484345
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't speak to the idea of creating `opensshMinimal`, but apparently what you found checks out. Either OpenSSL provides the crypto primitives or it falls back to lib(x)crypt.
