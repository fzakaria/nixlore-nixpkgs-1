From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 03:37:04 +0000
Message-ID: <368656.rc1898784256@nixpkgs.nixlore.dev>
In-Reply-To: <368656.r2524469756@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.r2524469756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898784256
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/backport_request.yml b/.github/ISSUE_TEMPLATE/backport_request.yml
> @@ -0,0 +1,111 @@
> [...]
> +  - type: "checkboxes"
> +    id: "sanity-check"
> +    attributes:
> +      label: "I assert that this issue is relevant for Nixpkgs"
> +      description: |
> +        This bug tracker is for actionable issues that have not [already been resolved](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport). Please ensure that this bug report is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+in%3Atitle+backport), and that you have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it while communicating in any NixOS space.
> +      options:
> +        - label: "I assert that this backport does not yet exist in an open pull request."

Can we move the URLs onto the labels? Doing that would avoid the need of the big paragraph before the actual list itself, which I think many people would just skip because frankly it's not very prominent (compare the size of the paragraph to the list, though if this is a Refined GitHub thing then feel free to ignore me)

https://github.com/user-attachments/assets/a0e9a0f9-8268-4775-a0b8-4d9305f18b15
