From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-node: 1.0.0-rc.11 -> 1.0.0-rc.12
Date: Sat, 06 Jul 2024 18:30:18 +0000
Message-ID: <323862.c2211843394@nixpkgs.nixlore.dev>
In-Reply-To: <323862@nixpkgs.nixlore.dev>
References: <323862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323862#issuecomment-2211843394
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank That's really interesting.  I don't know why, but tests fail for me regularly when trying to compile to `aarch64-linux`, but every time its a different test that fails. Also, it is one and only one test which times out and all other pass.  
I decided to just disable testing on `aarch64` .
@lorenzleutgeb what do you think?
