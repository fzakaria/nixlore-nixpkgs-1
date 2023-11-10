From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Fri, 10 Nov 2023 05:47:59 +0000
Message-ID: <266592.rc1388936510@nixpkgs.nixlore.dev>
In-Reply-To: <266592@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1388936510
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/osmo-rtl-sdr/default.nix b/pkgs/applications/radio/osmo-rtl-sdr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, libusb1
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "osmo-rtl-sdr";
> +  version = "2.0.1";
> +
> +  src = fetchgit {

Any reason you're not using `fetchFromGitea`? (:
