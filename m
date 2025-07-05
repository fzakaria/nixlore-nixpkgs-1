From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmath: init at 1.10.15
Date: Sat, 05 Jul 2025 20:23:25 +0000
Message-ID: <417018.rc2187669769@nixpkgs.nixlore.dev>
In-Reply-To: <417018.rc2187650795@nixpkgs.nixlore.dev>
References: <417018@nixpkgs.nixlore.dev> <417018.rc2187650795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417018#discussion_r2187669769
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    homepage = "https://lehtodigital.fi/lmath/";
> +    mainProgram = "lmath";
> +
> +    license = {
> +      fullName = "L'Math software license";
> +      url = "https://lehtodigital.fi/lmath/license/";
> +      free = false;
> +      redistributable = false;

Nixpkgs manual states the policy on this:

https://nixos.org/manual/nixpkgs/stable/#lib.licenses.unfree-unfree

> Unfree package that cannot be redistributed. You can build it yourself, but you cannot redistribute the output of the derivation. Thus it cannot be included in the Nixpkgs channel.
