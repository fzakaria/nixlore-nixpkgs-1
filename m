From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sun, 12 Jan 2025 19:11:23 +0000
Message-ID: <368656.rc1912518326@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1908741102@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1908741102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1912518326
X-GitHub-Login: SigmaSquadron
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

You are correct. Usually on my reports I manually edit the diffoscope log so it looks like a proper `diff`. I'll just mark it as a `console`-formatted log and leave it optional.
