From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: init at 2024-07-16
Date: Thu, 17 Oct 2024 18:02:33 +0000
Message-ID: <332273.rc1805198506@nixpkgs.nixlore.dev>
In-Reply-To: <332273.patch.f4279308f041@nixpkgs.nixlore.dev>
References: <332273@nixpkgs.nixlore.dev> <332273.patch.f4279308f041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332273#discussion_r1805198506
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "erlang-language-platform";
> +  version = "2024-07-16";
> +
> +  src = fetchurl {
> +    url = "https://github.com/WhatsApp/erlang-language-platform/releases/download/${version}/elp-${release}-otp-26.2.tar.gz";

Does this need to exist under the OTP 26 erlang version? I can't recall off-hand if that matters.
