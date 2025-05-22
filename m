From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-rs: Cannot find Git revision
Date: Thu, 22 May 2025 11:12:40 +0000
Message-ID: <390652.c2900831184@nixpkgs.nixlore.dev>
In-Reply-To: <390652@nixpkgs.nixlore.dev>
References: <390652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390652#issuecomment-2900831184
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoever gets this error with `git not found`, add git to the PATH (e.g `nix-shell -p git`) and it will work.

That's an unrelated issue. But yes, you basically need `git` in `PATH` for Nix to work properly.

This issue was due to the server maintenance, which has been long since resolved, so let's close it.
