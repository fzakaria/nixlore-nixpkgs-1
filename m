From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: Improve module request form
Date: Fri, 02 May 2025 19:02:15 +0000
Message-ID: <386288.rc2072032944@nixpkgs.nixlore.dev>
In-Reply-To: <386288.rc1976526545@nixpkgs.nixlore.dev>
References: <386288@nixpkgs.nixlore.dev> <386288.rc1976526545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386288#discussion_r2072032944
X-GitHub-Login: wolfgangwalther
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

Not sure why this thread is resolved, because this line **is** clearly a duplicate line.
