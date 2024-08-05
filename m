From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 05 Aug 2024 14:13:57 +0000
Message-ID: <310474.rc1704189111@nixpkgs.nixlore.dev>
In-Reply-To: <310474.rc1695500998@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.rc1695500998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1704189111
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    if [ "''${1}" = 'desktop' ]
> +    then
> +        /opt/todesk/bin/ToDesk
> +    elif [ "''${1}" = 'service' ]
> +    then
> +        /opt/todesk/bin/ToDesk_Service
> +    else
> +        ''${1}

This isn't resolved. Please let me know, why we should be able to run arbitrary commands in our `bubblewrap`environment
