From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Sun, 21 Jan 2024 18:28:14 +0000
Message-ID: <278343.c1902720549@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#issuecomment-1902720549
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like building it from source requires also building many other of their projects that this one depends on.
The build process is also inflexible since they rely on the source paths being present in the build directory.

I suggest simply building it from the tarball they provide in the release if you don't have the time/motivation to work around their build system and package everything they have in Nix.
