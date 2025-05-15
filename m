From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite 2025.2.3 -> 2025.4.2, add yechielw as a maintainer
Date: Thu, 15 May 2025 08:57:55 +0000
Message-ID: <406090.c2883083701@nixpkgs.nixlore.dev>
In-Reply-To: <406090@nixpkgs.nixlore.dev>
References: <406090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406090#issuecomment-2883083701
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is not much benefit from my point of view. `community` is the default for the package and I guess that people who are going for pro are able to get it done.
- This suggestion follows to `pkgs/by-name` guidelines
- Not every burpsuite pro user is a nix pro...
- Many people use nixpkgs as a package manager on non nix OSs and just install packages with `nix-env -iA`
> The commit messages for [dae10d0](https://github.com/NixOS/nixpkgs/pull/406090/commits/dae10d0ac83a73a2535da1b10a7274c5af56f200) is wrong. The changes doesn't affect `maintainers` but `burpsuite`.

Fix it, thanks
