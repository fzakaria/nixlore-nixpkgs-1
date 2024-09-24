From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qemu
Date: Tue, 24 Sep 2024 12:40:07 +0000
Message-ID: <344013.c2371159689@nixpkgs.nixlore.dev>
In-Reply-To: <344013@nixpkgs.nixlore.dev>
References: <344013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344013#issuecomment-2371159689
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghpzin Thanks, yeah, I'm pretty sure my flake is on the latest, I did:

```shell
> nix flake update
> git add -A && git commit -m "nix flake update"
> darwin-rebuild switch --flake .
```

And I get the same error. Not sure what else I need to do here. As far as I can tell, my `flake.lock` file says my `nixpkgs-unstable` dependency is using revision `9357f4f23713673f310988025d9dc261c20e70c6`
