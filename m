From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bibiman: init at 0.11.0
Date: Mon, 10 Mar 2025 10:35:23 +0000
Message-ID: <387542.rc1987023092@nixpkgs.nixlore.dev>
In-Reply-To: <387542.rc1985113042@nixpkgs.nixlore.dev>
References: <387542@nixpkgs.nixlore.dev> <387542.rc1985113042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387542#discussion_r1987023092
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-b684N4QFpj/bpDF3XdpUACPXQBXUFOiy3To7y1GY1ug=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-RWLKiYyUQUgAPPWTugp1G05X3B9SbknmpVLc7eSdn8U=";
> +
> +  meta = with lib; {

Sorry for that, I didn't know it was the case, should be good this time
