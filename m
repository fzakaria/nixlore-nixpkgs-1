From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corectrl fails to build
Date: Fri, 15 Dec 2023 22:07:40 +0000
Message-ID: <274374.c1858546175@nixpkgs.nixlore.dev>
In-Reply-To: <274374@nixpkgs.nixlore.dev>
References: <274374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274374#issuecomment-1858546175
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any currently supported channel is fine

What's odd is that it was reported as `22.11` in the first place. 
I did install it as such, but since then I've been using `nixos-unstable`:

```
[j@lear:~]$ nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```
