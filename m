From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 14 Nov 2024 11:57:13 +0000
Message-ID: <347353.rc1842099133@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc1841977495@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc1841977495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r1842099133
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    pname = "linkwarden-source";
> +    inherit version;
> +
> +    src = fetchFromGitHub {
> +      owner = "linkwarden";
> +      repo = "linkwarden";
> +      rev = "v${version}";
> +      hash = "sha256-jAsv69dO9Mi4i2TuGM14rUU4+42UbrM96YXJunYMJWM=";

No idea how that happened, fixed now
