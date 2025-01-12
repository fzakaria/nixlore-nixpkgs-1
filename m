From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sun, 12 Jan 2025 19:11:47 +0000
Message-ID: <368656.rc1912518360@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1908738415@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1908738415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1912518360
X-GitHub-Login: SigmaSquadron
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

Replaced with the (optional) Nixpkgs commit.
