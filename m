From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Sat, 23 Dec 2023 19:08:24 +0000
Message-ID: <275638.c1868353306@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#issuecomment-1868353306
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any progress with re-doing it with overrides?
> 
> I'm sorry but I haven't been able to adapt the prusa-slicer package as I'm confused by all those versions and patches that get applied. If anyone wants to pick this up, let me know if I can help test otherwise I'll continue using the flake or the less elegant package submitted here
> 
> This was my latest try that build, but the override is not applied correctly: https://gist.github.com/pinpox/75699f3c3468c4171ba4b244912fd1c9

You don’t need to use `prusa-slicer`, just reference it and its relationship to `super-slicer` as the approach you should take to packaging this. This should be a file in the same directory as `bambu-studio` that simply overrides `bambu-studio`.
