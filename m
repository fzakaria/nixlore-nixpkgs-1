From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd 18 is missing an include directory that is supposed to be installed
Date: Sun, 03 Nov 2024 17:11:12 +0000
Message-ID: <351962.c2453499562@nixpkgs.nixlore.dev>
In-Reply-To: <351962@nixpkgs.nixlore.dev>
References: <351962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351962#issuecomment-2453499562
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I copied the build code for it and removed all the path setting from the wrapper

If you removed `@clang@/resource-root/include`, then clangd would have no way about knowing about the directory which contains the necessary includes.

Your bug as it stands leaves it not very clear what the underlying problem is. Please include exact details on what you are running, reproduction steps, and what errors you see. Without that it's only possible to speculate about what the problem is, especially if you are taking additional (not publicly documented steps, such as removing perhaps important include paths) to try and fix things.
