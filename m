From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 23:01:30 +0000
Message-ID: <336261.rc1788401255@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1788222291@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1788222291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788401255
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/codeowners-validator/default.nix b/ci/codeowners-validator/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    })
> +    # Undoes part of the above PR: We don't want to require write access
> +    # to the repository, that's only needed for GitHub's native CODEOWNERS.
> +    # Furthermore, it removes an unneccessary check from the code
> +    # that breaks tokens generated for GitHub Apps.
> +    ./permissions.patch
> +    # Allows setting a custom CODEOWNERS path using the OWNERS_FILE env var
> +    ./owners-file-name.patch

Makes sense, thanks!
