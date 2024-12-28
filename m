From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 16:09:16 +0000
Message-ID: <368656.rc1898947080@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898906388@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898906388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898947080
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/01 bug_report.yml b/.github/ISSUE_TEMPLATE/01 bug_report.yml
> @@ -0,0 +1,159 @@
> [...]
> +  - type: "textarea"
> +    id: "how-to-reproduce"
> +    attributes:
> +      label: "Steps to Reproduce"
> +      description: "Please include a step-by-step guide for reproducing this issue."
> +      placeholder: |
> +        1. Ensure you are running Nix on Linux in an ARM machine.
> +        2. Launch `hello` using the terminal with `nix run nixpkgs#hello`.

Due to Point 5 in that essay, I'm inclined to agree with you and delete all of the placeholders. I guess we can use GitHub notes to explain how we want the fields to be filled?

For instance:

> [!IMPORTANT]
> Please write the steps to reproduce this issue in numbered bullet points, as concisely as possible.
