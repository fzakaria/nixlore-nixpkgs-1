From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 07:37:23 +0000
Message-ID: <368656.rc1898863222@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898785413@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898785413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898863222
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.yml b/.github/ISSUE_TEMPLATE/bug_report.yml
> @@ -0,0 +1,165 @@
> [...]
> +
> +        > [!IMPORTANT]
> +        > If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
> +      options:
> +        - "Please select a version."
> +        - "- Unstable (25.05)"
> +        - "- Stable (24.11)"
> +        - "- Oldstable (24.05)"

Hmm. That doesn't sound right either. I think "previous" sounds more neutral and comes off as less judgemental ("deprecated" sounds like we aren't offering any more support, which isn't necessarily true)
