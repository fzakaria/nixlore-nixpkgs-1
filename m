From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Thu, 04 Apr 2024 06:56:42 +0000
Message-ID: <300343.rc1551030456@nixpkgs.nixlore.dev>
In-Reply-To: <300343.rc1548075618@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.rc1548075618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1551030456
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -33,187 +35,178 @@ beamPackages.mixRelease rec {
> [...]
> +          cat >> config/config.exs <<EOF
> +          Mix.Config.config :mime, :types, %{
> +            "application/xml" => ["xml"],
> +            "application/xrd+xml" => ["xrd+xml"],
> +            "application/jrd+json" => ["jrd+json"],
> +            "application/activity+json" => ["activity+json"],
> +            "application/ld+json" => ["activity+json"],
> +            "image/apng" => ["apng"]

Thanks. I was unable to find that in my local repository checkout, but it turns out I was looking at the wrong branch. Sorry about that.
