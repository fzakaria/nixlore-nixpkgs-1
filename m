From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip-nondeterminism: doesn't work without setting the type
Date: Tue, 17 Jun 2025 13:11:29 +0000
Message-ID: <382824.c2980334608@nixpkgs.nixlore.dev>
In-Reply-To: <382824@nixpkgs.nixlore.dev>
References: <382824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382824#issuecomment-2980334608
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should set the type whenever we use strip-nondeterminism in case file doesn't work.
