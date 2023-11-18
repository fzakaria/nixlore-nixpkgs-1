From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "sharedown: mark broken"
Date: Sat, 18 Nov 2023 23:47:23 +0000
Message-ID: <268372.c1817679725@nixpkgs.nixlore.dev>
In-Reply-To: <268372@nixpkgs.nixlore.dev>
References: <268372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268372#issuecomment-1817679725
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 268372` won't build it automatically, as the store-path didn't change.

Within the review shell (on x86_64-linux, chromium already built), though:
```
cd nixpkgs/
nix-build -A sharedown
/nix/store/s5m45dmhbqvbr28rd1cnn3czm9gs1vkx-Sharedown-5.3.1
```
