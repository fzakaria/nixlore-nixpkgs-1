From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Fri, 21 Mar 2025 09:18:43 +0000
Message-ID: <391730.c2742778429@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2742778429
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite weird, since I am also on x86 linux and the binary works normally.
Could you please post the results of running:
```sh
nix run github:arunoruto/flake#copilot-language-server -L -- --version
```
This was kinda a fear of mine, which I addressed here: https://github.com/NixOS/nixpkgs/pull/388201#issuecomment-2709103978, but lets try to find the problem and reproduce it!
