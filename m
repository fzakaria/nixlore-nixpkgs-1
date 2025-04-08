From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 18:39:05 +0000
Message-ID: <385960.rc2033829775@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2033511086@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2033511086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2033829775
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/arrayDifference/arrayDifference.bash b/pkgs/build-support/setup-hooks/arrayUtilities/arrayDifference/arrayDifference.bash
> @@ -0,0 +1,63 @@
> +# shellcheck shell=bash
> +
> +# arrayDifference
> +# Computes the difference of two arrays.

Good idea -- I updated the description to make that more clear.
