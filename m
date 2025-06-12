From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: add yamlfmt
Date: Thu, 12 Jun 2025 22:39:12 +0000
Message-ID: <416115.rc2143766594@nixpkgs.nixlore.dev>
In-Reply-To: <416115.rc2142657032@nixpkgs.nixlore.dev>
References: <416115@nixpkgs.nixlore.dev> <416115.rc2142657032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416115#discussion_r2143766594
X-GitHub-Login: SigmaSquadron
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

Won't this add a random `2` to the actual template?
