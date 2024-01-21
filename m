From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Sun, 21 Jan 2024 18:33:49 +0000
Message-ID: <278343.c1902722110@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#issuecomment-1902722110
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like building it from source requires also building many other of their projects that this one depends on. The build process is also inflexible since they rely on the source paths being present in the build directory.
> 
> I suggest simply building it from the tarball they provide in the release if you don't have the time/motivation to work around their build system and package everything they have in Nix.

Thanks. I can also contact them but also in case they agree to change their source files, it will require time. The `package.nix` in this PR is already using the tarball and it works correctly.
