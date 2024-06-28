From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Fri, 28 Jun 2024 13:00:25 +0000
Message-ID: <320266.rc1658707396@nixpkgs.nixlore.dev>
In-Reply-To: <320266.rc1658702924@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.rc1658702924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1658707396
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
> @@ -0,0 +1,60 @@
> [...]
> +    else
> +        echoPrefix="Did not"
> +    fi
> +    # The return value of this function is this variable:
> +    echo "$echoPrefix"
> +    # And in anycase we want these to be printed in the build log, useful for
> +    # debugging, so we print these to stderr.
> +    echo "$echoPrefix" found version "$version" in the  output of the command \

Also, the output `Did not found` should read `Did not find`.
