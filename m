From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added an error message when using enableFakechroot under darwin
Date: Mon, 15 Jul 2024 12:04:30 +0000
Message-ID: <327336.rc1677719870@nixpkgs.nixlore.dev>
In-Reply-To: <327336.rc1677696425@nixpkgs.nixlore.dev>
References: <327336@nixpkgs.nixlore.dev> <327336.rc1677696425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327336#discussion_r1677719870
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

@NixOS/documentation-team Do you guys have input on this? Is there a convention we're not aware of? And would you think this is fitting? Any input is appreciated! 🫶
