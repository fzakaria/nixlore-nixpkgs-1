From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvdb (dependency of bambu-studio, incompatible boost versions)
Date: Wed, 06 Nov 2024 16:54:52 +0000
Message-ID: <353863.c2460303801@nixpkgs.nixlore.dev>
In-Reply-To: <353863@nixpkgs.nixlore.dev>
References: <353863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353863#issuecomment-2460303801
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I also looked at this the other day and was confused because the default `boost` had been updated for quite a while on unstable.

it might be nice if any remaining packages which override openvdb add a prefix to the `pname` so it's clearer when reporting issues e.g. `bambu-studio-openvdb`
