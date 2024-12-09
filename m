From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: fix darwin build
Date: Mon, 09 Dec 2024 01:05:46 +0000
Message-ID: <348092.c2526573289@nixpkgs.nixlore.dev>
In-Reply-To: <348092@nixpkgs.nixlore.dev>
References: <348092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348092#issuecomment-2526573289
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ## `nixpkgs-review` result
> 
> Are you building with the sandbox enabled? I'm already aware that this fails with it on (as does the `polyml` dependency).
> 
> I also figured out why it still builds in Hydra anyway: if #29087 is up-to-date, Hydra simply doesn't have sandboxing enabled on Darwin in the first place. Maybe CONTRIBUTING.md should be updated to clarify that it's only enabled on Linux? That's what made me think it was enabled on Darwin too.

No, I don't use sandbox on darwin.
