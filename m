From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Sun, 28 Jan 2024 17:47:01 +0000
Message-ID: <284327.rc1468909650@nixpkgs.nixlore.dev>
In-Reply-To: <284327.patch.033d82240799@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.patch.033d82240799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1468909650
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-cli/default.nix b/pkgs/applications/audio/spotify-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "spotify-cli";
> +  version = "0.3.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "ledesmablt";
> +    repo = pname;
> +    rev = "8e0ad476079a722a39dd2072195c6b4562d18a4d";

It would be helpful to note why you are pinning to a specific revision.
