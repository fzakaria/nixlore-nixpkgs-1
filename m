From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Mon, 25 Mar 2024 04:20:00 +0000
Message-ID: <271342.rc1537038436@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1536915220@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1536915220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1537038436
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryzen_monitor_ng/package.nix b/pkgs/by-name/ry/ryzen_monitor_ng/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # Upstream has not updated ryzen_smu header version
> +  # This fork corrects ryzen_smu header version and
> +  # adds support for Matisse AMD CPUs.
> +  src = fetchFromGitHub {
> +    owner = "plasmin";
> +    repo = "ryzen_monitor_ng";
> +    rev = "8b7854791d78de731a45ce7d30dd17983228b7b1";
> +    sha256 = "sha256-fcW2fEsCFliRnMFnboR0jchzVIlCYbr2AE6AS06cb6o=";

Agreed
