From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ISSUE_TEMPLATE: various improvements for consistency
Date: Fri, 06 Jun 2025 13:04:56 +0000
Message-ID: <414508.rc2132162134@nixpkgs.nixlore.dev>
In-Reply-To: <414508.rc2132151036@nixpkgs.nixlore.dev>
References: <414508@nixpkgs.nixlore.dev> <414508.rc2132151036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414508#discussion_r2132162134
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
> @@ -20,7 +20,9 @@ body:
>  
>          > [!TIP]
>          > For instance, if you were filing a bug against the [`hello`](https://search.nixos.org/packages?channel=unstable&from=0&size=1&buckets=%7B%22package_attr_set%22%3A%5B%22No%20package%20set%22%5D%2C%22package_license_set%22%3A%5B%22GNU%20General%20Public%20License%20v3.0%20or%20later%22%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=hello) package about it failing to launch on ARM Linux, your title would be as follows:
> -        > `hello: fails to launch on aarch64-linux`
> +        > ```
> +        > hello: fails to launch on aarch64-linux
> +        > ```

In the current issue template this is placed on a new line, but formatted as an in-line code block. I think a multi-line code-block is more appropriate in this case.
