From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Mon, 01 Sep 2025 17:23:36 +0000
Message-ID: <306767.c3242971389@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-3242971389
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went through all the comments and changes and this is great!
> 
> There's only one thing that annoys me, the "qualified application domain name" `io.github.fgsfdsfgs.perfect_dark`.
> 
> @normalcea wouldn't `perfect_dark` be fine with you? It would be a lot more intuitive when launching the game from the cmdline.

This ultimately isn't that much of an issue because `meta.mainProgram` is set to this executable so it will be discovered by command line users. Users themselves can just alias this name to whatever name they want in their shell. 

Also this would involve also having to patch the desktop file as well and not just the executable which just adds more noise to the derivation to solve an issue that isn't ours to solve.
