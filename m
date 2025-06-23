From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: add notice for authors packaging their own projects
Date: Mon, 23 Jun 2025 06:27:20 +0000
Message-ID: <418943.rc2160810353@nixpkgs.nixlore.dev>
In-Reply-To: <418943.patch.4e582f846611@nixpkgs.nixlore.dev>
References: <418943@nixpkgs.nixlore.dev> <418943.patch.4e582f846611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418943#discussion_r2160810353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -58,7 +59,7 @@ Special care has to be taken with security-critical software components. Because
>  
>  This section describes a general framework of understanding and exceptions might apply.
>  
> -Luckily it's pretty easy to maintain your own package set with Nix, which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.
> +If the package you'd like to submit doesn't meet the criteria above, you can still maintain and distribute it to Nix users in other ways, such as by including a `flake.nix` (or `default.nix` if you prefer not to use flakes) in the project's repository, or by submitting your package to the [Nix User Repository](https://github.com/nix-community/nur).

The explanation this sentence gives is important, but the sentence is *very* long now.

How about something like:

```suggestion
If your package candidate doesn't meet the criteria above, you can still maintain and distribute it to Nix users in other ways, for example:
* Include a `flake.nix` or `default.nix` in the project's repository.
* Submit your package to the [Nix User Repository](https://github.com/nix-community/nur).
```
