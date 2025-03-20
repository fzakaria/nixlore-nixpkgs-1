From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeus-cli: init at 1.6.7
Date: Thu, 20 Mar 2025 01:18:29 +0000
Message-ID: <383699.rc2004594329@nixpkgs.nixlore.dev>
In-Reply-To: <383699.patch.b7502c307fc9@nixpkgs.nixlore.dev>
References: <383699@nixpkgs.nixlore.dev> <383699.patch.b7502c307fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383699#discussion_r2004594329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeus-cli/package.nix b/pkgs/by-name/ze/zeus-cli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  patches = [
> +    ./fix_script_name.patch
> +    ./fix_writable.patch
> +  ];
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

I can't find the source repo for this. Don't they commit the lock file there?
