From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: add config.yml to explain why package requests were removed
Date: Tue, 24 Jun 2025 16:51:11 +0000
Message-ID: <419618.rc2164485790@nixpkgs.nixlore.dev>
In-Reply-To: <419618.patch.6d09ce6cc990@nixpkgs.nixlore.dev>
References: <419618@nixpkgs.nixlore.dev> <419618.patch.6d09ce6cc990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419618#discussion_r2164485790
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/config.yml b/.github/ISSUE_TEMPLATE/config.yml
> @@ -0,0 +1,22 @@
> +blank_issues_enabled: true
> +contact_links:
> +  - name: Package Request
> +    url: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
> +    about: |
> +      Package requests were removed, as maintainers should generally try to package stuff
> +      that they use. There's an increased risk of breakage being unnoticed over time, and
> +      a broken package is often worse than no package. Since there's no notability

I thought there was a notability requirement as defined in [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package):

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.
