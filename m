From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnirsi: init at unstable-2025-07-01
Date: Fri, 04 Jul 2025 02:53:58 +0000
Message-ID: <398068.rc2184187712@nixpkgs.nixlore.dev>
In-Reply-To: <398068.patch.cb7c35283c5a@nixpkgs.nixlore.dev>
References: <398068@nixpkgs.nixlore.dev> <398068.patch.cb7c35283c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398068#discussion_r2184187712
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fnirsi/default.nix b/pkgs/development/python-modules/fnirsi/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "fnirsi-usb-power-data-logger";
> +  # https://github.com/baryluk/fnirsi-usb-power-data-logger/pull/26
> +  version = "unstable-2025-07-01";
> +
> +  src = fetchFromGitHub {
> +    owner = "baryluk";
> +    repo = "fnirsi-usb-power-data-logger";
> +    rev = "5aaecf514d92fe1ce1bfcc4051ab37c38798d264";

I'm not sure how okay it is to pull from a PR directly as a package, seems odd
