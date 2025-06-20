From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISSUE_TEMPLATES: refactor
Date: Fri, 20 Jun 2025 05:54:12 +0000
Message-ID: <418174.rc2158108213@nixpkgs.nixlore.dev>
In-Reply-To: <418174.rc2157815298@nixpkgs.nixlore.dev>
References: <418174@nixpkgs.nixlore.dev> <418174.rc2157815298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418174#discussion_r2158108213
X-GitHub-Login: qweered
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

No, there is no default now and you must select version. Previously you can leave value "Please select version" and submit it
