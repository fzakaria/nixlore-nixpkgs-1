From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 13:49:27 +0000
Message-ID: <407629.c2886784295@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2886784295
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, but it would be great if we could somehow include this by default. The issue probably being that we can only include this for packages that aren't in the dependency closure of systemdMinimal. I don't know if there is any way to do that (how do we deal with other hooks that are enabled by default? They will at least depend on some things like bash, coreutils, etc).
