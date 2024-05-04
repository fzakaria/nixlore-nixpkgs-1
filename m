From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Sat, 04 May 2024 14:45:34 +0000
Message-ID: <309032.rc1590000065@nixpkgs.nixlore.dev>
In-Reply-To: <309032.rc1589989328@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev> <309032.rc1589989328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#discussion_r1590000065
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -31,5 +31,26 @@ jobs:
> [...]
> +            * [ ] The PR deserves an addition to the release notes
> +            * [ ] The PR will cause a state migration which risks the loss of user data
> +
> +            Reasons why a breaking change still needs to be backported:
> +
> +            * [ ] The PR updates security critical applications, such as `firefox` and `chromium`
> +            * [ ] The PR is required to continue interoperating with external services, such as `spotify`, `steam`, and `discord`
> +            * [ ] Other, detailed in a comment below

Can we extend the workflow to have the bot comment on all PRs targeting `release-xx.yy` and `staging-xx.yy` with a similar checklist?
