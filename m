From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Sat, 01 Feb 2025 10:52:57 +0000
Message-ID: <374921.rc1938251652@nixpkgs.nixlore.dev>
In-Reply-To: <374921.rc1921506723@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev> <374921.rc1921506723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#discussion_r1938251652
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -28,6 +28,12 @@
>        - any-glob-to-any-file:
>          - .github/**/*
>          - ci/**/*
> +"backport: release-24.11":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - .github/**/*

Backporting those changes in #378508 to make this work seamlessly.
