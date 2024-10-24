From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 11:54:10 +0000
Message-ID: <350909.c2435069451@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2435069451
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeh I'm getting flashback on native-image and the substrate-vm systems. These are self-contained compiler environments, it sounds like hands dirty kind of work here. I think if you compile unsandboxed, the Foundation headers will be found on your own system. But in this compiler in a compiler environment, it's probably not found. Does it work if you disable nix_sandbox?
