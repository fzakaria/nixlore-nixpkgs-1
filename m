From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Fri, 27 Jun 2025 17:59:18 +0000
Message-ID: <411958.c3013948635@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3013948635
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that Pg18 will benefit from building with a new dependency, liburing:
**io_method**=io_uring (execute asynchronous I/O using io_uring, requires a build with --with-liburing / -Dliburing)
Perhaps there may be more?
