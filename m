From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 07:05:14 +0000
Message-ID: <368656.rc1898853536@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898785590@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898785590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898853536
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.yml b/.github/ISSUE_TEMPLATE/bug_report.yml
> @@ -0,0 +1,165 @@
> [...]
> +        > [!IMPORTANT]
> +        > If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
> +      options:
> +        - "Please select a version."
> +        - "- Unstable (25.05)"
> +        - "- Stable (24.11)"
> +        - "- Oldstable (24.05)"
> +      default: 0

We default to "pick a version", unless I did an oops.

Note: GitHub saves your last pick in drop-downs. If you selected Unstable in a previous form, it'll pre-select Unstable for you next time you complete the same form.
