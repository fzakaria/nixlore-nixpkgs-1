From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libidn2
Date: Tue, 11 Jun 2024 22:40:22 +0000
Message-ID: <315742.c2161717870@nixpkgs.nixlore.dev>
In-Reply-To: <315742@nixpkgs.nixlore.dev>
References: <315742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315742#issuecomment-2161717870
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be building on unstable. Do you mind bumping and trying again?

```
[15:39:53] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A libidn2
/nix/store/kiqzr1v51rrqm9armhyfl9s9sv9vz9a6-libidn2-2.3.7-bin
```
