From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Sun, 02 Mar 2025 02:48:57 +0000
Message-ID: <386288.rc1976528851@nixpkgs.nixlore.dev>
In-Reply-To: <386288.rc1976526545@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.rc1976526545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r1976528851
X-GitHub-Login: Pandapip1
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

This is not a duplicate of the line below. It's what's being used in place of https://github.com/NixOS/nixpkgs/pull/386288#discussion_r1976526578.
