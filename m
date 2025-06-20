From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISSUE_TEMPLATES: refactor
Date: Fri, 20 Jun 2025 06:00:59 +0000
Message-ID: <418174.rc2158115856@nixpkgs.nixlore.dev>
In-Reply-To: <418174.rc2157816286@nixpkgs.nixlore.dev>
References: <418174@nixpkgs.nixlore.dev> <418174.rc2157816286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418174#discussion_r2158115856
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/06_module_request.yml b/.github/ISSUE_TEMPLATE/06_module_request.yml
> @@ -60,7 +59,7 @@ body:
>      attributes:
>        label: "Notify maintainers"
>        description: |
> -        Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
> +        If there is already a package for this module, please mention the people who are in the **Maintainers** list of that package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.

Is it always like this? People commonly ask for modules that don't need packages and for modules wnen there is no packages already in nixpkgs
 https://github.com/NixOS/nixpkgs/issues/415267
https://github.com/NixOS/nixpkgs/issues/370702
