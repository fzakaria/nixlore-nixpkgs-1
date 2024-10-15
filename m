From: "nrakochy" <nrakochy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nginx
Date: Tue, 15 Oct 2024 16:07:16 +0000
Message-ID: <347946.c2414440520@nixpkgs.nixlore.dev>
In-Reply-To: <347946@nixpkgs.nixlore.dev>
References: <347946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347946#issuecomment-2414440520
X-GitHub-Login: nrakochy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I do not have a public repo I can share, the aforementioned `nix build` cmd is the simplest repro I have
```
nix build -I nixpkgs=flake:github:NixOS/nixpkgs/24.05 nixpkgs#nginx
```
>  This builds master, the NIX_PATH modification has no effect with flakes.

I suppose I am misunderstanding the `nix build -I` docs. If `nix build` does not honor this path, then I suppose we are at an impasse

https://github.com/user-attachments/assets/4f9c93cd-65bb-4612-8999-fd2c7b261060
