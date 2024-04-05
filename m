From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Fri, 05 Apr 2024 16:01:07 +0000
Message-ID: <296973.rc1553936429@nixpkgs.nixlore.dev>
In-Reply-To: <296973.rc1550091550@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.rc1550091550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1553936429
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +, fetchFromGitHub
> +, installShellFiles
> +, testers
> +, little_boxes
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "little_boxes";

> The hyphenated style is preferred in all three package names.

"preferred" does not imply "mandatory"; especially it is not blocking.

> That does not prove that this preference is correct

The burden of proving it is not correct and should/must be fixed (whether here or in SDL_xxxx) is yours.

And the block of text you provided falls short on sustaining this burden.

> , or that it is correct to always adopt a package name the same with the upstream in this regard.

The burden of proving it is not correct and should/must be fixed (whether here or in SDL_xxxx) is yours.

Also, pulling the docs:

> The pname attribute should be identical to the upstream package name.

> The key words must, must not, required, shall, shall not, should, should not, recommended, may, and optional in this section are to be interpreted as described in RFC 2119. Only emphasized words are to be interpreted in this way.

> This word [must], or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a different course.

---------

At best this is nitpick, and it resides on the sole discretion of package writer.

Otherwise, if you want a different rewording, please open a pull request against the docs. The purpose of the current docs is clearly not clear enough for you.
