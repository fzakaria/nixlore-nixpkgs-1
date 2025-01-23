From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/nixos symlink no longer works on nixos-unstable-small
Date: Thu, 23 Jan 2025 04:24:17 +0000
Message-ID: <350036.c2608824791@nixpkgs.nixlore.dev>
In-Reply-To: <350036@nixpkgs.nixlore.dev>
References: <350036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350036#issuecomment-2608824791
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the multi-user install of nix on the main website (version 2.26.0), and I got the symlink error message:
```
> nix --version
nix (Nix) 2.26.0
> nix-instantiate '<nixpkgs>' -A hello
error: path '/nix/var/nix/profiles/per-user/root/channels' is a symlink
```
Any ideas how to get around this. The issue name should probably be updated because it is a pretty big regression.
