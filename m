From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISSUE_TEMPLATES: refactor
Date: Fri, 20 Jun 2025 00:22:14 +0000
Message-ID: <418174.rc2157815298@nixpkgs.nixlore.dev>
In-Reply-To: <418174.patch.3ae647a751aa@nixpkgs.nixlore.dev>
References: <418174@nixpkgs.nixlore.dev> <418174.patch.3ae647a751aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418174#discussion_r2157815298
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
> @@ -34,32 +34,36 @@ body:
> [...]
> -        - "Please select a version."
> -        - "- Unstable (25.11)"
> -        - "- Stable (25.05)"
> -        - "- Previous Stable (24.11)"
> -      default: 0
> +        - "Unstable (25.11)"
> +        - "Stable (25.05)"
> +        - "Previous Stable (24.11)"

Does this mean that the new default is NixOS unstable? We do not want that: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898785590
