From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 22.2.2 -> 23.2.2
Date: Sat, 21 Oct 2023 19:30:33 +0000
Message-ID: <262442.c1773902378@nixpkgs.nixlore.dev>
In-Reply-To: <262442@nixpkgs.nixlore.dev>
References: <262442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262442#issuecomment-1773902378
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on a linux nixpkgs-review failed quickly
> 
> ```
> d-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-262442/build.nix
> error: hash mismatch in fixed-output derivation '/nix/store/nnq9z764630xgn2253s538kys7lwcx0x-dbeaver-23.2.2-maven-deps.drv':
>          specified: sha256-heWOdk/ovjSOUdlMMb1ZD5Mav2NYH8YjESTEWo9ytXk=
>             got:    sha256-ammqolVrVwlgR/DH/IXvad7LbbSkHDzWA8qFPxxU6gg=
> ```

Yeah I have to look into the maven hashes. Each platform is reporting different hashes in ofborg.
