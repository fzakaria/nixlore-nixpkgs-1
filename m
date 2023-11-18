From: "UmBsublime" <UmBsublime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octoprint
Date: Sat, 18 Nov 2023 20:48:41 +0000
Message-ID: <268351.c1817635206@nixpkgs.nixlore.dev>
In-Reply-To: <268351@nixpkgs.nixlore.dev>
References: <268351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268351#issuecomment-1817635206
X-GitHub-Login: UmBsublime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are absolutely right... Rooky mistake.

Running the following resolved my pebcak issue:

```
nix-channel --add https://nixos.org/channels/nixos-23.05 nixos
nix-channel --update
```
