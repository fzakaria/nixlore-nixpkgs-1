From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Mon, 10 Jun 2024 07:51:53 +0000
Message-ID: <312413.rc1632757702@nixpkgs.nixlore.dev>
In-Reply-To: <312413.rc1632383203@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.rc1632383203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1632757702
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  python3,
> +  testers,
> +  mcdreforged,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "mcdreforged";
> +  version = "2.12.3";

> This is also feedback to you, especially in the python package area where you are not aware of all the reviewing points. All the examples in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md mention pyproject and if we want to make it a hard requirement, it is easier if many packages already contain it.

Every piece of feedback is good, but I really wish they could be pointed out in time, so the original author of the PR can learn from them and adjust its PR, without frustration.

> Not necessarily, especially when I am reviewing things on the phone where opening a PR is not as easy.

Then maybe it's better to not say anything at all in that case?
