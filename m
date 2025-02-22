From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Sat, 22 Feb 2025 21:19:44 +0000
Message-ID: <380683.c2676407027@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2676407027
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I've rebased onto the latest staging to get that fix, changed my symlink test code to use `umask` instead of `chmod` so it works on the older Coreutils, and [am testing again now](https://github.com/Rhys-T/nur-packages/actions/runs/13476653195).

**Edit**: Nope, something's still wrong - the Linux version of the test is failing. Or… failing to fail, or something. Trying to get more info now.
