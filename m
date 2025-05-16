From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Fri, 16 May 2025 13:21:26 +0000
Message-ID: <400046.rc2093040898@nixpkgs.nixlore.dev>
In-Reply-To: <400046.rc2089725725@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.rc2089725725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2093040898
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  qttools,
> +  zlib,
> +  gnumake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "x2gokdriveclient";
> +  version = "0.0.0.1";

I decided to go with the newer version BUT that lead to me needing to use the git:// url (see comment in code) because the x2go project doesn't seem to work with unreliable infrastructure or the URLs mentioned in the repo don't work. the https:// and http:// URLs mentioned on the git-web interface consistently return status 500.
