From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add info about PR labels
Date: Wed, 04 Dec 2024 01:50:50 +0000
Message-ID: <361539.rc1868585964@nixpkgs.nixlore.dev>
In-Reply-To: <361539.patch.4e58ca41aada@nixpkgs.nixlore.dev>
References: <361539@nixpkgs.nixlore.dev> <361539.patch.4e58ca41aada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361539#discussion_r1868585964
X-GitHub-Login: fricklerhandwerk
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

You could link to those labels, so people can see all the items with these labels. One caveat is that renaming the label will break the link.
