From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Sun, 09 Jun 2024 23:35:16 +0000
Message-ID: <312413.rc1632429515@nixpkgs.nixlore.dev>
In-Reply-To: <312413.rc1632383203@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.rc1632383203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1632429515
X-GitHub-Login: SuperSandro2000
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

This is also feedback to you, especially in the python package area where you are not aware of all the reviewing points. All the examples in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md mention pyproject and if we want to make it a hard requirement, it is easier if many packages already contain it.

> Between opening PR and leaving them without maintenance for months

I was hoping for feedback from the other core python maintainers on the approach. I should bring it up again in the matrix channel.

> Second, given your expertise with Nix, it would likely be faster and more efficient for you to provide a PR to address the issue directly.

Not necessarily, especially when I am reviewing things on the phone where opening a PR is not as easy.

> Third, this particular PR had been awaiting review/merge for 3 weeks. Only after it was merged did you provide a review. Do you understand how frustrating this is for contributors?

It probably came up in the merge/review threads recently, hence I and you picked it up
