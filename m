From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Wed, 11 Jun 2025 15:59:03 +0000
Message-ID: <385960.rc2140554323@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094201507@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094201507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2140554323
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
> +#
> +# Arguments:
> +# - inputArrRef: a reference to an array (not mutated, may alias outputArrRef)
> +# - outputArrRef: a reference to an array (mutated only by appending, may alias inputArrRef)

Done in the latest
