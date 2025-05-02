From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Fri, 02 May 2025 19:13:06 +0000
Message-ID: <386288.rc2072043304@nixpkgs.nixlore.dev>
In-Reply-To: <386288.patch.b2a7c5d9d13e@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.patch.b2a7c5d9d13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r2072043304
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/07_module_request.yml b/.github/ISSUE_TEMPLATE/07_module_request.yml
> @@ -59,7 +42,7 @@ body:
>      attributes:
>        label: "Notify maintainers"
>        description: |
> -        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
> +        Please mention the people who are in the **Maintainers** list of any related packages. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.

I'm not sure why we talk about maintainers for related packages here - there are `meta.maintainers` for modules as well!
