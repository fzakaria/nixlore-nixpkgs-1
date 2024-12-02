From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Mon, 02 Dec 2024 16:21:41 +0000
Message-ID: <353578.rc1866154554@nixpkgs.nixlore.dev>
In-Reply-To: <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev> <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#discussion_r1866154554
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -4,7 +4,55 @@
> [...]
> +
> +If you (yes, you!) use the component(s) changed in this PR, please test the component(s) built from this PR and report your findings.
> +
> +## How can reviewers test this?
> +
> +<!--
> +In order for your PR to be merged, it must be reviewed by someone else.
> +To increase the amount of people that are able to review your PR, please provide simple and easy to execute steps that reviewers can follow to convince themselves that your changes work as intended.

```suggestion
To increase the number of people who are able to review your PR, please provide simple and easy to execute steps that reviewers can follow to convince themselves that your changes work as intended.
```

"Amount" is for uncountable quantities, people are not things
