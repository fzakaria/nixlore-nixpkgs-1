From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Passwordless user sudo broken
Date: Sat, 24 May 2025 07:14:08 +0000
Message-ID: <380625.c2906534756@nixpkgs.nixlore.dev>
In-Reply-To: <380625@nixpkgs.nixlore.dev>
References: <380625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380625#issuecomment-2906534756
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also ran into this...I changed `password` to `""` (also a bit confused why my `hashedPasswordFile` doesn't override it...) and now i'm locked out of sudo and need to `chroot` in from boot media to be able to add the other options (because no `sudo` means no switching configurations afaik)
