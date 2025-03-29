From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Sat, 29 Mar 2025 19:27:19 +0000
Message-ID: <394012.c2764192361@nixpkgs.nixlore.dev>
In-Reply-To: <394012@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#issuecomment-2764192361
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


 I see, true...
We might as well just change the name of `fetchCargoTarball`'s output :)  problem solved?
(Do note that the hash actually depends on name for fetchCargoTarball because $name is used to create the tarball. Unfortunate, because if we change the name the hash will change. But the hash is expected to change anyways. (Except if someone already generated a hash with a new version, in that case they'll get a new hash))
