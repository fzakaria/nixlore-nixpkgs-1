From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve `pkgs/by-name` code, minor fix
Date: Wed, 07 Feb 2024 23:52:07 +0000
Message-ID: <287083.c1933130666@nixpkgs.nixlore.dev>
In-Reply-To: <287083@nixpkgs.nixlore.dev>
References: <287083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287083#issuecomment-1933130666
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't avoid `pkgs/by-name` CI failing here because it's a bit too clever: It detects that I'm moving `sbcl` out of `pkgs/by-name` again, but this is a rare case where it's totally justified :)
