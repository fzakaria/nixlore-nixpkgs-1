From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goverlay: move to `pkgs/by-name`, link libGL, and distro info fix
Date: Wed, 12 Feb 2025 02:33:12 +0000
Message-ID: <379786.c2652509292@nixpkgs.nixlore.dev>
In-Reply-To: <379786@nixpkgs.nixlore.dev>
References: <379786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379786#issuecomment-2652509292
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because it's Pascal. You can remove that rpath workaround if it doesn't work for you.

Adding `LD_LIBRARY_PATH` has a potential problem of affecting other executables it runs, anyway.
