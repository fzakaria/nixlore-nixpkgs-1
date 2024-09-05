From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/languages-frameworks/python: Reword section to make commit rules a bit clearer
Date: Thu, 05 Sep 2024 01:52:35 +0000
Message-ID: <339643.rc1744700794@nixpkgs.nixlore.dev>
In-Reply-To: <339643.rc1744684936@nixpkgs.nixlore.dev>
References: <339643@nixpkgs.nixlore.dev> <339643.rc1744684936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339643#discussion_r1744700794
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2017,10 +2017,12 @@ The following rules are desired to be respected:
> [...]
>  * The file is formatted with `nixfmt-rfc-style`.
> -* Commit names of Python libraries should reflect that they are Python
> -  libraries, so write for example `python311Packages.numpy: 1.11 -> 1.12`.
> -  It is highly recommended to specify the current default version to enable
> -  automatic build by ofborg.
> +* Commit names of Python libraries must reflect that they are Python
> +  libraries (e.g. `python311Packages.numpy: 1.11 -> 1.12`).
> +* The current default version of python should be included

I'd argue that while they deal with the same subject matter (commit messages), they are separate conventions and belong in separate entries.
