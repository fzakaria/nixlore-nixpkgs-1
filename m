From: "olynch" <olynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2022-final -> 2023.202411
Date: Tue, 23 Jan 2024 19:19:14 +0000
Message-ID: <281054.c1906767590@nixpkgs.nixlore.dev>
In-Reply-To: <281054@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054#issuecomment-1906767590
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a different error:

```
> nix shell 'github:xworld21/nixpkgs/texlive-20240114#texliveSmall'                                                                                                                                     
error: derivation '/nix/store/bfh4bw2mqavfnizd32zbrs3dplcsn32s-texlive-2023-env.drv' does not have wanted outputs 'man'
```
