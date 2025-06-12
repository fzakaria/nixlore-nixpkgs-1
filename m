From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Thu, 12 Jun 2025 18:44:12 +0000
Message-ID: <405600.c2967833534@nixpkgs.nixlore.dev>
In-Reply-To: <405600@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#issuecomment-2967833534
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cuddled the `if … then; elif … then … fi;` in the script to be denser… which is a little easier to read/understand by collapsing the shell noise while still being POSIX-compliant.
