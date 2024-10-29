From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 13:09:25 +0000
Message-ID: <352029.c2444180213@nixpkgs.nixlore.dev>
In-Reply-To: <352029@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#issuecomment-2444180213
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For testing the packages I usually run this:
>
> ```nix
> nix-shell -E 'with import <nixpkgs> {}; callPackage ./pkgs/by-name/wp/wprs/package.nix {}'
> ```
Hey but

![image](https://github.com/user-attachments/assets/10da71e3-4b1b-46ee-a71b-77a5e430e717)

This is making me difficult.
