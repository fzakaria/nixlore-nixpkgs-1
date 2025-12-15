From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2vst: init at 0-unstable-2020-06-06
Date: Mon, 15 Dec 2025 04:31:37 +0000
Message-ID: <423593.rc2617898148@nixpkgs.nixlore.dev>
In-Reply-To: <423593.patch.fc2c209c18f1@nixpkgs.nixlore.dev>
References: <423593@nixpkgs.nixlore.dev> <423593.patch.fc2c209c18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423593#discussion_r2617898148
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lv/lv2vst/package.nix b/pkgs/by-name/lv/lv2vst/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0-unstable-2020-06-06";
> +
> +  src = fetchFromGitHub {
> +    owner = "x42";
> +    repo = "lv2vst";
> +    rev = "30a669a021812da05258519cef9d4202f5ce26c3";
> +    fetchSubmodules = false;
> +    sha256 = "sha256-WFVscNivFrsADl7w5pSYx9g+UzK2XUBF7x0Iqg8WKiQ=";

https://github.com/NixOS/nixpkgs/issues/325892
