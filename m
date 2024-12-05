From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add info about PR labels
Date: Thu, 05 Dec 2024 19:54:46 +0000
Message-ID: <361539.rc1871993816@nixpkgs.nixlore.dev>
In-Reply-To: <361539.rc1868585964@nixpkgs.nixlore.dev>
References: <361539@nixpkgs.nixlore.dev> <361539.rc1868585964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361539#discussion_r1871993816
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -690,6 +690,9 @@ Ask them nicely whether they still intend to review your PR and find yourself an
>  
>  - Improve skimmability: use a simple descriptive PR title (details go in commit titles) outlining _what_ is done and _why_.
>  - Improve discoverability: apply all relevant labels, tick all relevant PR body checkboxes.
> +- Add labels:
> +  - If your PR needs a review, add the `needs_reviewer` label

I didn't link on purpose, because the link isn't very useful. You can't add it to a PR from that page, and it doesn't show any description/details about the label. And since like you said it could break if the name is changed, on balance it seems better to not include it. I'd much rather have people just type it in; and if they get renamed to `9.needs: reviewer` like misuzu mentioned, github will still show that option when you type in `needs`
