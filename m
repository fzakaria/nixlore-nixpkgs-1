From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: add yamlfmt
Date: Fri, 13 Jun 2025 06:13:16 +0000
Message-ID: <416115.rc2144279301@nixpkgs.nixlore.dev>
In-Reply-To: <416115.rc2142657032@nixpkgs.nixlore.dev>
References: <416115@nixpkgs.nixlore.dev> <416115.rc2142657032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416115#discussion_r2144279301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
> @@ -101,7 +101,7 @@ body:
>        label: "Notify maintainers"
>        description: |
>          Please mention the people who are in the **Maintainers** list of the offending package. This is done by by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
> -      value: |
> +      value: |2

Nope, this is part of the YAML multi-line string syntax. See https://yaml-multiline.info/ and play around with the demo. Especially the "Include indentation indicator" setting.
