From: "scoiatael" <scoiatael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gg
Date: Wed, 10 Apr 2024 17:53:31 +0000
Message-ID: <299856.c2048145566@nixpkgs.nixlore.dev>
In-Reply-To: <299856@nixpkgs.nixlore.dev>
References: <299856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299856#issuecomment-2048145566
X-GitHub-Login: scoiatael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I have a working build for 0.15.3 in https://github.com/scoiatael/dotfiles/blob/d5b31462aa930e0d337b80a8aa69382f2496e884/packages/gg/default.nix if anyone needs inspiration. 

Unfortunately it took some tweaking of `package-lock.json` by hand to make it build and so it probably won't work on anything other than `darwin-arm64`. Probably next step would be to stop using `fetchNpmDeps` and instead let `npm` correctly resolve all the dependencies by itself.
