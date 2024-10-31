From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Thu, 31 Oct 2024 16:45:40 +0000
Message-ID: <352657.c2450348009@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2450348009
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to upgrade the module, not just the package passed to it. You're also passing the seahub derivation where seafile-server is expected I believe.
