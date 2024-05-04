From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Sat, 04 May 2024 13:40:59 +0000
Message-ID: <309032.rc1589989328@nixpkgs.nixlore.dev>
In-Reply-To: <309032.patch.be41c8e76a5f@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev> <309032.patch.be41c8e76a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#discussion_r1589989328
X-GitHub-Login: risicle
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

One issue is that this will not be shown for manual backports, of which there are quite a few. So a lot of people won't see this detail - which is why I was suggesting putting information in CONTRIBUTING.
