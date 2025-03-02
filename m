From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Sun, 02 Mar 2025 02:51:14 +0000
Message-ID: <386288.rc1976528999@nixpkgs.nixlore.dev>
In-Reply-To: <386288.rc1976526545@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.rc1976526545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r1976528999
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/07_module_request.yml b/.github/ISSUE_TEMPLATE/07_module_request.yml
> @@ -72,6 +55,8 @@ body:
>      attributes:
>        label: "I assert that this issue is relevant for Nixpkgs"
>        options:
> +        - label: "I assert that this module does not yet exist in [NixOS Unstable](https://search.nixos.org/options?channel=unstable)."
> +          required: true

You misunderstand. The line below says the following:
> I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) **or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).**
