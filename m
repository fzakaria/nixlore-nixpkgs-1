From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine can't load OpenGL if its called from /nix/store
Date: Sun, 05 Nov 2023 05:31:55 +0000
Message-ID: <265560.c1793643131@nixpkgs.nixlore.dev>
In-Reply-To: <265560@nixpkgs.nixlore.dev>
References: <265560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265560#issuecomment-1793643131
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  nix.registry.nixpkgs.flake = inputs.nixpkgs;
  environment.etc."nix/inputs/nixpkgs".source = inputs.nixpkgs;
  nix.nixPath = [ "/etc/nix/inputs" ];
}
```
