From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Fri, 15 Dec 2023 11:52:11 +0000
Message-ID: <268055.rc1427890644@nixpkgs.nixlore.dev>
In-Reply-To: <268055.rc1427864639@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev> <268055.rc1427864639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1427890644
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/when/package.nix b/pkgs/by-name/wh/when/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +, fetchFromBitbucket
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname   = "when";
> +  version = "1.1.45";
> +
> +  src = fetchFromBitbucket {

I appreciate your attention to details. However, I'd like to share my approach to reviews, especially concerning first-time contributors.

My primary goal is to guide these new contributors in addressing the most critical issues in their submissions. For aspects like coding style, which can be easily managed through a linter or are not strictly enforced by our CI processes, I often choose not to focus on them during the initial review stages. This approach is intentional – being overly meticulous on minor points can sometimes be **counterproductive**, potentially **discouraging** new contributors from ongoing participation.

In line with this, I usually refrain from making additional stylistic or non-critical comments post-merge unless they bring significant value or insights. This helps maintain a welcoming and constructive environment for all contributors, especially those who are just beginning their journey with Nix.
