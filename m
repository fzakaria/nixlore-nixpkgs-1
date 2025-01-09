From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Thu, 09 Jan 2025 12:50:44 +0000
Message-ID: <368656.rc1908741102@nixpkgs.nixlore.dev>
In-Reply-To: <368656.patch.5f291530a1ea@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.patch.5f291530a1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1908741102
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_unreproducible_package.yml b/.github/ISSUE_TEMPLATE/10_unreproducible_package.yml
> @@ -0,0 +1,172 @@
> [...]
> +    attributes:
> +      label: "Diffoscope log"
> +      description: |
> +        Please copy and paste the relevant `diffoscope` log output, gathered from the steps above.
> +        This will be automatically formatted into a `diff`, so no need for backticks.
> +      render: "diff"
> +    validations:
> +      required: true

Have you tested this works? diffoscope and diff have different output formats. I'd be OK with this section being optional.
