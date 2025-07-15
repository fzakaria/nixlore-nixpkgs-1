From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: make aliases supported for 2 years/4 releases
Date: Tue, 15 Jul 2025 15:48:54 +0000
Message-ID: <414656.rc2207896702@nixpkgs.nixlore.dev>
In-Reply-To: <414656.patch.30588d2e6300@nixpkgs.nixlore.dev>
References: <414656@nixpkgs.nixlore.dev> <414656.patch.30588d2e6300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414656#discussion_r2207896702
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -10,6 +10,11 @@ lib: self: super:
>  
>  # A script to convert old aliases to throws and remove old
>  # throws can be found in './maintainers/scripts/remove-old-aliases.py'.
> +# We aim to run it after each nixos release branchoff. Feel free to

Nitpick: Who is 'we'? The release manager? If so, this should probably be documented in whatever checklist is used. If it's not a defined person at all, I'd be surprised if this ever happens.

Alternatively, there could be a CI that periodically runs the script and opens a new PR. If this is the route that ends up happening, I don't think it would be out of scope to mention that intention here.
