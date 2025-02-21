From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Fri, 21 Feb 2025 22:05:56 +0000
Message-ID: <380683.c2675641619@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2675641619
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it a problem that I'm rebuilding All The Things even on Linux, where the thing I'm testing for can't even happen? ~~If so, I might be able to split it into a separate hook that only runs on Darwin and other systems that support symlink permissions.~~ **Edit**: Nope, that won't work - see https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2675838423.
