From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Sun, 05 May 2024 04:47:42 +0000
Message-ID: <309032.rc1590207716@nixpkgs.nixlore.dev>
In-Reply-To: <309032.patch.be41c8e76a5f@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev> <309032.patch.be41c8e76a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#discussion_r1590207716
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -31,5 +31,26 @@ jobs:
> [...]
> +
> +            * [ ] The PR contains major version updates
> +            * [ ] The PR changes or removes existing functionality
> +            * [ ] The PR contains backward-incompatible changes to the `.override*` interface of a derivation
> +            * [ ] The PR deserves an addition to the release notes
> +            * [ ] The PR will cause a state migration which risks the loss of user data
> +
> +            Reasons why a breaking change still needs to be backported:

We don't need the section above if we have this section, I would say. It's either an non-breaking backport or it falls into the firefox/electron/propritary webservice category.
