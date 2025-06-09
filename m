From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Mon, 09 Jun 2025 22:34:27 +0000
Message-ID: <385960.rc2136604630@nixpkgs.nixlore.dev>
In-Reply-To: <385960.rc2094201507@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.rc2094201507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2136604630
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

Fair enough -- I added it only in so far as to make clear the properties the function has, I'm okay with removing it to say that the output is fully replaced by the resulting sorted array.
