From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 16:17:34 +0000
Message-ID: <368656.rc1898948073@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898785498@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898785498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898948073
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.yml b/.github/ISSUE_TEMPLATE/bug_report.yml
> @@ -0,0 +1,165 @@
> [...]
> +  - type: "textarea"
> +    id: "metadata"
> +    attributes:
> +      label: "System Metadata"
> +      description: "Please run `nix-shell -p nix-info --run \"nix-info -m\"` on a terminal and paste the output of that command here."
> +      placeholder: |
> +        - system: `"aarch64-linux"`
> +        - host os: `Linux 1.0.0, NixOS, 17.09 (Hummingbird), a31ce27`

Marking as resolved as all placeholders were removed.
