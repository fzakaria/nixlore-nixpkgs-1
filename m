From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Thu, 14 Nov 2024 00:30:24 +0000
Message-ID: <310484.rc1841361849@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1841076300@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1841076300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1841361849
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -960,11 +966,14 @@ in {
>            (filter (x: x != null) (map (flip getAttr user) passwordOptions));
>        in optional (!unambiguousPasswordConfiguration) ''
>          The user '${user.name}' has multiple of the options
> -        `hashedPassword`, `password`, `hashedPasswordFile`, `initialPassword`
> -        & `initialHashedPassword` set to a non-null value.
> +        `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`,

TIL
