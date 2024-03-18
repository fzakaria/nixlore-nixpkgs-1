From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 15:59:11 +0000
Message-ID: <296127.rc1528837612@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1528787385@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1528787385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528837612
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-mail/package.nix b/pkgs/by-name/pr/proton-mail/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +, dpkg
> +, electron
> +}
> +:
> +stdenv.mkDerivation rec {
> +  pname = "proton-mail";
> +  versionBase = "1.0.0";
> +  versionSuffix = "beta";

we don't need it. the verison of the .deb is 1.0.0 but the "beta" is implied in the release notes and in the description. I thought it would be fair to the users to know that this is in fact still in beta. But if you don't think it's needed, I can make this just version = "1.0.0". No strong feelings here
