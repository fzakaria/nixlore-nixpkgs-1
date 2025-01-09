From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Thu, 09 Jan 2025 12:49:09 +0000
Message-ID: <368656.rc1908738415@nixpkgs.nixlore.dev>
In-Reply-To: <368656.patch.5f291530a1ea@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.patch.5f291530a1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1908738415
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_unreproducible_package.yml b/.github/ISSUE_TEMPLATE/10_unreproducible_package.yml
> @@ -0,0 +1,172 @@
> [...]
> +      options:
> +        - "Please select a version."
> +        - "- Unstable (25.05)"
> +        - "- Stable (24.11)"
> +        - "- Previous Stable (24.05)"
> +      default: 0
> +    validations:
> +      required: true

I don't think we need to ask for this here: people experienced enough to care about reproducibility will know to report against unstable. At max we should tell them that (but I don't think that's necessary either). Perhaps we could ask the particular nixpkgs commit they tested.
