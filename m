From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/python: fix typos
Date: Sat, 29 Jun 2024 06:05:45 +0000
Message-ID: <322267.rc1659611278@nixpkgs.nixlore.dev>
In-Reply-To: <322267.patch.d6de00150e26@nixpkgs.nixlore.dev>
References: <322267@nixpkgs.nixlore.dev> <322267.patch.d6de00150e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322267#discussion_r1659611278
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2028,7 +2025,7 @@ no maintainer, so maintenance falls back to the package set maintainers.
>  
>  ### Updating packages in bulk {#python-package-bulk-updates}
>  
> -There is a tool to update alot of python libraries in bulk, it exists at
> +There is a tool to update a lot of python libraries in bulk, it exists at

Using `a lot` feels weird, here's another proposal:

```
A tool to bulk-update numerous Python libraries is available in the repository at `maintainers/scripts/update-python-libraries`.
```
