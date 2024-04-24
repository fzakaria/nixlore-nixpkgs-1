From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Wed, 24 Apr 2024 02:12:09 +0000
Message-ID: <301730.rc1577144234@nixpkgs.nixlore.dev>
In-Reply-To: <301730.rc1555529448@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.rc1555529448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1577144234
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    npmDepsHash = "sha256-mMVDhdYAEmbW/jaK6q4YhcGbE10mfrvlr8CNCFBMpIU=";
> +
> +    npmFlags = [ "--ignore-scripts" ];
> +
> +    postPatch = ''
> +      cp ${./vscode-spectral-package-lock.json} ./package-lock.json
> +      chmod +w package-lock.json

Thank you. I fixed this point out in https://github.com/NixOS/nixpkgs/pull/301730/commits/f8ec4143c53310eab7468930bd4013270625f720.
