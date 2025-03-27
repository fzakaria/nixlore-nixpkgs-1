From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.unity-test-parser: init at 0.1.1
Date: Thu, 27 Mar 2025 12:27:56 +0000
Message-ID: <392487.rc2016470227@nixpkgs.nixlore.dev>
In-Reply-To: <392487.rc2015183811@nixpkgs.nixlore.dev>
References: <392487@nixpkgs.nixlore.dev> <392487.rc2015183811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392487#discussion_r2016470227
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unity-test-parser/default.nix b/pkgs/development/python-modules/unity-test-parser/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "unity-test-parser";
> +    tag = "v${version}";
> +    hash = "sha256-x5kbNvQn1RxGaHGnXWKAkaBfwCpGW7lHlkHaYRGqCyE=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ETCLabs/unity-test-parser/pull/4.patch";

Done. Thank you :)
