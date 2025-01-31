From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Fri, 31 Jan 2025 04:30:35 +0000
Message-ID: <354733.rc1936664115@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1936392091@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1936392091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1936664115
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -1,128 +1,138 @@
> [...]
> +    patchShebangs .
> +  '';
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +    export PATH=$out/bin:$PATH
> +  '';
> +

I swear every time I rebase onto a branch it scares me now. I don't want to mass ping... again...

Rebased on the latest master and will use the writable home hook across the board
