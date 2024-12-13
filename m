From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeno-backends-*/plugins-*: init at 1.1.0
Date: Fri, 13 Dec 2024 12:36:12 +0000
Message-ID: <364855.rc1883876036@nixpkgs.nixlore.dev>
In-Reply-To: <364855.rc1883769616@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev> <364855.rc1883769616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855#discussion_r1883876036
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix b/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "zenoh-backend-influxdb";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eclipse-zenoh";
> +    repo = "zenoh-backend-influxdb";
> +    rev = version;

fixed
