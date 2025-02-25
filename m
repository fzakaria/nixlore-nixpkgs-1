From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningstream: init at 0.4.3
Date: Tue, 25 Feb 2025 20:15:29 +0000
Message-ID: <385065.rc1970483031@nixpkgs.nixlore.dev>
In-Reply-To: <385065.patch.6e23095df793@nixpkgs.nixlore.dev>
References: <385065@nixpkgs.nixlore.dev> <385065.patch.6e23095df793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385065#discussion_r1970483031
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningstream/package.nix b/pkgs/by-name/li/lightningstream/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "0.4.3";
> +in
> +buildGoModule {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "PowerDNS";
> +    repo = pname;

Is there a good reason for this to be one way or the other when the repo name == the binary name == the package name?
