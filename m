From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rosenpass: move preStart into script to workaround systemd bug
Date: Wed, 15 May 2024 16:34:34 +0000
Message-ID: <311986.c2112994052@nixpkgs.nixlore.dev>
In-Reply-To: <311986@nixpkgs.nixlore.dev>
References: <311986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311986#issuecomment-2112994052
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please provide more context? Which bug? https://github.com/systemd/systemd/pull/24734#issuecomment-1925440546? Is it what @wahjava mentioned here https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1925444736? If so, then I'd like to defer to @wahjava and get their opinion.

If it's a workaround until systemd 256, maybe add a comment to move it back once NixOS is on systemd 256 or newer?
