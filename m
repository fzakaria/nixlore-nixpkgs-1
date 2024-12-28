From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 03:37:49 +0000
Message-ID: <368656.rc1898784291@nixpkgs.nixlore.dev>
In-Reply-To: <368656.r2524469756@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.r2524469756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898784291
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/backport_request.yml b/.github/ISSUE_TEMPLATE/backport_request.yml
> @@ -0,0 +1,111 @@
> [...]
> +        - label: "I assert that this is not a duplicate of any known issue."
> +          required: true
> +        - label: "I assert that I have read the Code of Conduct and agree to abide by it."
> +          required: true
> +  - type: "markdown"
> +    attributes:
> +      value: |
> +        # Thank you for helping improve NixOS!

I wonder: the whole NixOS vs. Nixpkgs thing already confuses a lot of people, so should we just say Nix instead?
