From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Sun, 17 Nov 2024 21:18:16 +0000
Message-ID: <356803.c2481580607@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2481580607
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you do a `git pull` or a `nix flake update` before? Right now `release-24.05` and `nixos-24.05` point to [e8c38b7](https://github.com/NixOS/nixpkgs/commit/e8c38b73aeb218e27163376a2d617e61a2ad9b59) and I cannot reproduce your build failure on my mac with `aarch64-darwin`.

I cloned nixpkgs then ran the commands. My `nixos-24.05` is also on [e8c38b7]

```bash
git log --oneline | head -n 1
```
```
e8c38b73aeb2 [Backport release-24.05] {firefox{,-beta,-devedition,-esr-128},floorp,librewolf}-unwrapped: make override work (#356588)
```
