From: "EmergentMind" <EmergentMind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Tue, 26 Nov 2024 17:36:20 +0000
Message-ID: <310484.rc1858978681@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1858978681
X-GitHub-Login: EmergentMind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -57,9 +57,9 @@ let
> [...]
>      {option}`password` and {option}`hashedPasswordFile`
>      controls what password is set for the user.
> -    {option}`hashedPassword` overrides both
> -    {option}`password` and {option}`hashedPasswordFile`.
> -    {option}`password` overrides {option}`hashedPasswordFile`.
> +    {option}`hashedPasswordFile` overrides both
> +    {option}`password` and {option}`hashedPassword`.
> +    {option}`password` overrides {option}`hashedPassword`.

For easier reading comprehension and consistency with the tests, this line should precede line 60 so that the explanation of overrides builds upon itself.
