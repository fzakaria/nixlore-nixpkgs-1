From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update_installed_extensions.sh` will ALWAYS fail with the redhat.java (and possibly others) extensions
Date: Tue, 23 Sep 2025 06:18:07 +0000
Message-ID: <329271.c3322577141@nixpkgs.nixlore.dev>
In-Reply-To: <329271@nixpkgs.nixlore.dev>
References: <329271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329271#issuecomment-3322577141
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah after some toiling with VSCode and their undocumented API I managed to produce a workaround at my repo for this issue. It ended up being quite instructive, to say the least.

As for removing the script, I think that's a good idea. Unless there is someone willing to maintain it, it's just old cruft that doesn't work.

I might be willing to PR my package into Nixpkgs as a replacement, but it's not ready for everyone.
