From: "dtgagnon" <dtgagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: windsurf
Date: Thu, 02 Jan 2025 04:13:31 +0000
Message-ID: <356478.c2567270289@nixpkgs.nixlore.dev>
In-Reply-To: <356478@nixpkgs.nixlore.dev>
References: <356478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356478#issuecomment-2567270289
X-GitHub-Login: dtgagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have most of a package with a script for automatic updates thrown together, but it's just based on the workaround KenMacD shared.

Haven't packaged anything the 'legit' way yet, so I'm hesitant to put my hat in the ring when someone with actual knowledge may be able to take care of this with less fuss.

Here's what I have so far - the script works to update the package, except for the SHA256 line. Doesn't work there yet, I just do that manually most of the time.

https://github.com/dtgagnon/nix-config/tree/main/packages/windsurf
