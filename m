From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ols: Illegal hardware instruction (core dumped)
Date: Wed, 05 Feb 2025 10:46:53 +0000
Message-ID: <374371.c2636379115@nixpkgs.nixlore.dev>
In-Reply-To: <374371@nixpkgs.nixlore.dev>
References: <374371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374371#issuecomment-2636379115
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because --version is not a real flag, so it's running the actual lsp code, which excepts stdin data, so it just hangs. From what I can tell `ols version` is the actual version command.
