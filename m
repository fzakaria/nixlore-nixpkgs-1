From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 03:31:22 +0000
Message-ID: <368656.rc1898783690@nixpkgs.nixlore.dev>
In-Reply-To: <368656.r2524469756@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.r2524469756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898783690
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/backport_request.yml b/.github/ISSUE_TEMPLATE/backport_request.yml
> @@ -0,0 +1,111 @@
> [...]
> +    attributes:
> +      label: "Notify Maintainers"
> +      description: |
> +        Please mention the people who are in the `meta.maintainers` list of the offending package. This is done by prefixing the person's username with an '@' character. You can quickly go to the `meta` attribute set of a package by searching for it on the [NixOS Package Search](https://search.nixos.org/packages) and clicking the "📦 Source" button.
> +
> +        Please note that the maintainer attribute name does not always match the maintainer's GitHub username. If that occurs, try looking in [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) for the maintainer attribute name, and checking if the maintainer has a listed GitHub username.
> +
> +        If in doubt, check `git blame` for whoever last touched the package. Please add the mentions above the `---` characters.

This is *really, really* technical. I think it'd be better if we just tell people to consult the "Maintainers" section on `search.nixos.org` (perhaps we should add a button to copy all maintainers' GitHub IDs for a package?)

https://github.com/user-attachments/assets/c93241bc-46d6-4650-b56b-fd1d8bf574a6
