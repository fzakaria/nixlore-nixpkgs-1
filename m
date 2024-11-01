From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-oscilloscope: init at 0.17
Date: Fri, 01 Nov 2024 11:54:43 +0000
Message-ID: <280521.rc1825738137@nixpkgs.nixlore.dev>
In-Reply-To: <280521.rc1825737554@nixpkgs.nixlore.dev>
References: <280521@nixpkgs.nixlore.dev> <280521.rc1825737554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280521#discussion_r1825738137
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  fftw,
> +  libxml2,
> +  curl,
> +  jansson,
> +  enable9361 ? true,
> +  libad9361,
> +# enable9166 ? true,
> +# libad9166,

Nevermind, I see now that libad9166 is not packaged in nixpkgs yet.
