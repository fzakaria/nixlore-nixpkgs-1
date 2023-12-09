From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-jdk: generates link to non-existing file
Date: Sat, 09 Dec 2023 19:13:01 +0000
Message-ID: <272884.c1848619560@nixpkgs.nixlore.dev>
In-Reply-To: <272884@nixpkgs.nixlore.dev>
References: <272884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272884#issuecomment-1848619560
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce this. What does `nix build nixpkgs#jetbrains.jdk` give for you?

My bad in naming the PR, the package does build but the man output of it points to broken symlink

I am building on master branch, commit ff932567f6177d1a4ac2c7c73db3a3e750bc4bf7 system x86_64-linux.
@GenericNerdyUsername
