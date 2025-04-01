From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor does not correctly handle git deps by rev
Date: Tue, 01 Apr 2025 19:19:06 +0000
Message-ID: <395252.c2770459864@nixpkgs.nixlore.dev>
In-Reply-To: <395252@nixpkgs.nixlore.dev>
References: <395252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395252#issuecomment-2770459864
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So: what you may want to do is either manually edit the lockfile to only use the git-based dependency.
Or add a patch(?) to Cargo.toml to force `notify` to be that same dependency.

The first option is much easier.
