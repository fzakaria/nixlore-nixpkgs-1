From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 14 Nov 2024 12:34:31 +0000
Message-ID: <347353.rc1842145023@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc1841977495@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc1841977495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r1842145023
X-GitHub-Login: B4dM4n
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

The tag was moved from linkwarden/linkwarden@043589b3015803e195a87a2747540da95dc3f377 to linkwarden/linkwarden@91494b0188434982c5d9ebc201e73a17bdaed33b :unamused:
