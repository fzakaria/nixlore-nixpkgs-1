From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP]: screen-pipe: 0.1.48 -> 0.1.93; switch remote.
Date: Sat, 19 Oct 2024 23:05:58 +0000
Message-ID: <345912.c2424275978@nixpkgs.nixlore.dev>
In-Reply-To: <345912@nixpkgs.nixlore.dev>
References: <345912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345912#issuecomment-2424275978
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually just checking to update this dependency. They dont commit the Cargo.lock from their repo, so you have to generate it and copy it over to nixpkgs. The process is not super straightforward. Ive open an issue upstream to ask them to commit the lockfile. Then updating the dependency should just be a nix-update away.
Just saying this is not standard, hopefully it doesnt discourage you from contributing in the future.
