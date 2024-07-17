From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added an error message when using enableFakechroot under darwin
Date: Wed, 17 Jul 2024 07:48:39 +0000
Message-ID: <327336.rc1680590458@nixpkgs.nixlore.dev>
In-Reply-To: <327336.rc1677696425@nixpkgs.nixlore.dev>
References: <327336@nixpkgs.nixlore.dev> <327336.rc1677696425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327336#discussion_r1680590458
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -561,6 +561,8 @@ This allows the function to produce reproducible images.
>    This allows scripts that perform installation in `/` to work as expected.
>    This can be seen as an equivalent of `RUN ...` in a `Dockerfile`.
>  
> +This does not work under `darwin`!

I've removed the documentation part and have added a bit more text to the assert error message. Thanks for the input!

Really helpful to get those kind of insights when only starting the journey of contributing. Thank you!
