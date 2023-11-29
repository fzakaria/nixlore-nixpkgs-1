From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 08:16:47 +0000
Message-ID: <270727.rc1408906222@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408403935@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408403935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408906222
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/perlless.section.md b/nixos/doc/manual/configuration/profiles/perlless.section.md
> @@ -0,0 +1,5 @@
> +# Perlless {#sec-perlless}
> +
> +Render your system completely perlles (i.e. without the perl interpreter). This

The [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#setup-hook-perl) refers to Perl either as `perl` (the command) or Perl (the language). It would be nice to be consistent.

Can you also add a disclaimer here about the `nixos-rebuild switch` limitation? This could be very surprising to people.
