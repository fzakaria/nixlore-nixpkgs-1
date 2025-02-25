From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: run ssh tests on linux
Date: Tue, 25 Feb 2025 15:49:56 +0000
Message-ID: <385033.c2682461018@nixpkgs.nixlore.dev>
In-Reply-To: <385033@nixpkgs.nixlore.dev>
References: <385033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385033#issuecomment-2682461018
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 there's some test failures on Darwin (both aarch64 and x86_64):

  https://github.com/user-attachments/assets/9ba88ed7-3a95-4153-8791-82b5d027ab9c
  https://github.com/user-attachments/assets/78afda85-a24a-414c-8ef2-e1a011238761

Command:
```
nix run "nixpkgs#nixpkgs-review" -- pr --print-result --systems "aarch64-darwin x86_64-darwin" 385033
```
