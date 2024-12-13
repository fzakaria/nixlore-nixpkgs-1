From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeno-backends-*/plugins-*: init at 1.1.0
Date: Fri, 13 Dec 2024 11:08:23 +0000
Message-ID: <364855.rc1883769616@nixpkgs.nixlore.dev>
In-Reply-To: <364855.patch.6ed895d5553e@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev> <364855.patch.6ed895d5553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855#discussion_r1883769616
X-GitHub-Login: steeleduncan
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

`tag = ` and same in the other cases
