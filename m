From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Mon, 09 Jun 2025 17:44:20 +0000
Message-ID: <385960.rc2136182231@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094200907@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094200907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2136182231
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/sortArray/sortArray.bash b/pkgs/build-support/setup-hooks/arrayUtilities/sortArray/sortArray.bash
> @@ -0,0 +1,43 @@
> +# shellcheck shell=bash
> +
> +# sortArray
> +# Sorts inputArrRef and stores the result in outputArrRef.

Given most of these functions use output-passing style, I think it's okay to leave off the suffix (else they would almost all end with `Into`).
