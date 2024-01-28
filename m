From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Sun, 28 Jan 2024 19:37:00 +0000
Message-ID: <284327.rc1468925310@nixpkgs.nixlore.dev>
In-Reply-To: <284327.patch.a77b1604d9a8@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.patch.a77b1604d9a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1468925310
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  preBuild = ''
> +    export RELEASE_VERSION=${version}
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Control Spotify playback on any device through the command line.";

[Descriptions should not end with punctuation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
