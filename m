From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: add config.yml to explain why package requests were removed
Date: Tue, 24 Jun 2025 16:51:54 +0000
Message-ID: <419618.rc2164486957@nixpkgs.nixlore.dev>
In-Reply-To: <419618.patch.6d09ce6cc990@nixpkgs.nixlore.dev>
References: <419618@nixpkgs.nixlore.dev> <419618.patch.6d09ce6cc990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419618#discussion_r2164486957
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/config.yml b/.github/ISSUE_TEMPLATE/config.yml
> @@ -0,0 +1,22 @@
> [...]
> +      See the following resource to get familiar with the process:
> +
> +      https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
> +
> +      Then, reference the language-specific document in the `doc/languages-frameworks`
> +      directory for next steps:
> +
> +      https://github.com/NixOS/nixpkgs/tree/master/doc/languages-frameworks

I'd recommend sending people to the rendered HTML manual instead of the source documentation.
