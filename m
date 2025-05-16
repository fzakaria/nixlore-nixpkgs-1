From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 13:55:58 +0000
Message-ID: <407629.c2886800015@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2886800015
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would be great if we could somehow include this by default.

I'd agree, but i honestly have no idea how to make that happen either. The doc on check hooks is kinda lacking.
That said: I am not 100% certain that'd be a good idea. Adding a hook to everything is basically a world rebuild (=couldn't happen in a PR to master), the fallout would be hard to locate, and literally every package (with or without udev rules) would go through the hook code path checking for udev outputs.
