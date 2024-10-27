From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafc-ce: init at 2.0.1
Date: Sun, 27 Oct 2024 11:07:15 +0000
Message-ID: <335230.c2439969515@nixpkgs.nixlore.dev>
In-Reply-To: <335230@nixpkgs.nixlore.dev>
References: <335230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335230#issuecomment-2439969515
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built and tested the 2.0.1 package on x86-64 linux, works like a charm. I don't have a Darwin device to test that build, but seeing as it's a simple dotnet build, I assume it'll work.

I've added the Lua library file for aarch64 builds as it wouldn't launch without it when running on arm. I've only tested arm under `binfmt.emulatedSystems`, where I had display issues that I attribute to qemu. In either case, the upstream package doesn't provide arm linux builds, so it's not officially supported anyway.
