From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 22:14:17 +0000
Message-ID: <396451.rc2032082915@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2031763901@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2031763901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2032082915
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/zizmor.yml b/.github/zizmor.yml
> @@ -0,0 +1,46 @@
> [...]
> +# tracking this is at https://github.com/woodruffw/zizmor/issues/648.
> +#
> +# For more info, see the documentation: https://woodruffw.github.io/zizmor/usage/#ignoring-results
> +
> +rules:
> +  # These are all of our uses of "dangerous triggers," which in our case is basically
> +  # always `pull_request_trigger`. We've taken care to use this sparingly and with
> +  # care, but please think twice before adding a new usage here!

Yup, can do.
