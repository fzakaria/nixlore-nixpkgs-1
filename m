From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Sat, 15 Mar 2025 19:45:46 +0000
Message-ID: <390039.c2726961891@nixpkgs.nixlore.dev>
In-Reply-To: <390039@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#issuecomment-2726961891
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmssngr:
```log
       >        error: undefined variable 'tmssngr'
       >        at /nix/store/ly5dfdnwv9hh2p726611ds1k17535a06-source/pkgs/by-name/sm/smartsynchronize/package.nix:105:43:
       >           104|     platforms = lib.platforms.linux;
       >           105|     maintainers = with lib.maintainers; [ tmssngr ];
       >              |                                           ^
       >           106|   };
       > Command exited with non-zero status 1
```
You need to add yourself to the maintainer list, see <https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer> .
