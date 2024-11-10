From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: godot_4-mono
Date: Sun, 10 Nov 2024 23:59:39 +0000
Message-ID: <355073.c2466995858@nixpkgs.nixlore.dev>
In-Reply-To: <355073@nixpkgs.nixlore.dev>
References: <355073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355073#issuecomment-2466995858
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing you're using `boot.tmp.useTmpFs`?

I'm not sure why that would be a problem for hydra.  Do we need `big-parallel`?  Maybe there's some other problem causing this to use more space than usual?
