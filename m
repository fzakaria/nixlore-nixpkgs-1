From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Mon, 01 Jul 2024 20:07:25 +0000
Message-ID: <321015.c2200934798@nixpkgs.nixlore.dev>
In-Reply-To: <321015@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#issuecomment-2200934798
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Nix files are to be formatted with [nixfmt-rfc-style](https://search.nixos.org/packages?query=nixfmt).
> 
> Why is there not CI for this?

CI formatting is defined at:
https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/check-nix-format.yml#L39

Once formatted, CI formatting can be enabled there.
As you are adding *new* files, it doesn't exist there.
