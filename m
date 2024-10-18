From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] rsync: fix missing ipv6 support (again)
Date: Fri, 18 Oct 2024 08:37:30 +0000
Message-ID: <349349.c2421839202@nixpkgs.nixlore.dev>
In-Reply-To: <349349@nixpkgs.nixlore.dev>
References: <349349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349349#issuecomment-2421839202
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built this on macOS 14.7. rsync now successfully transfers files via IPv6 and invoking it with the `--ipv6` flag makes it call `ssh -6`.
