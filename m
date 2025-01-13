From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Mon, 13 Jan 2025 20:56:44 +0000
Message-ID: <342633.rc1913796602@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1913758680@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1913758680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1913796602
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -343,6 +343,20 @@ have a predefined type and string generator already declared under
> [...]
> +
> +:   A function taking an attribute set with values
> +    and returning a set with XML-specific attributes `type` and
> +    `generate` as specified [below](#pkgs-formats-result).
> +
> +    `format`
> +
> +    :   Input format. Because XML can not be translated one-to-one, we have to use intermediate formats. Possible values `["badgerfish"]`.

good idea. applied
