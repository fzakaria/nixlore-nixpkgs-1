From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Sun, 02 Mar 2025 02:30:58 +0000
Message-ID: <386288.rc1976526578@nixpkgs.nixlore.dev>
In-Reply-To: <386288.patch.b2a7c5d9d13e@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.patch.b2a7c5d9d13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r1976526578
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/07_module_request.yml b/.github/ISSUE_TEMPLATE/07_module_request.yml
> @@ -19,27 +19,10 @@ body:
> [...]
> -      options:
> -        - "Please select a version."
> -        - "- Unstable (25.05)"
> -        - "- Stable (24.11)"
> -        - "- Previous Stable (24.05)"
> -      default: 0
> -    validations:
> -      required: true

Why is this being removed? This is supposed to quickly filter people asking for modules that already exist on unstable, but don't know of their existence because they're running stable.
