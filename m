From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Sun, 05 May 2024 04:49:35 +0000
Message-ID: <309032.rc1590207895@nixpkgs.nixlore.dev>
In-Reply-To: <309032.rc1589989328@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev> <309032.rc1589989328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#discussion_r1590207895
X-GitHub-Login: Mic92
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

Manual backports might be an issue, but those people hopefully eventually see these examples and learn from them.
