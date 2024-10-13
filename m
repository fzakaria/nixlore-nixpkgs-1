From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nginx
Date: Sun, 13 Oct 2024 08:38:45 +0000
Message-ID: <347946.c2408885320@nixpkgs.nixlore.dev>
In-Reply-To: <347946@nixpkgs.nixlore.dev>
References: <347946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347946#issuecomment-2408885320
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build -I nixpkgs=flake:github:NixOS/nixpkgs/24.05 nixpkgs#nginx`

This doesn't do what you think it does. This builds master, the NIX_PATH modification has no effect with flakes.

> This appears to be the same issue reported in #295608

This is a duplicate of #295608 then.
