From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesctl: drop
Date: Wed, 06 Nov 2024 14:27:51 +0000
Message-ID: <353788.rc1831113606@nixpkgs.nixlore.dev>
In-Reply-To: <353788.rc1830649602@nixpkgs.nixlore.dev>
References: <353788@nixpkgs.nixlore.dev> <353788.rc1830649602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353788#discussion_r1831113606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -637,6 +637,7 @@ mapAliases {
>    libyamlcpp_0_3 = yaml-cpp_0_3; # Added 2023-01-29
>    lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
>    lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
> +  limesctl = throw "limesctl has been removed because it is insignificant."; # Added 2024-11-05

I don't know anything better. The package should have likely never been added and just stay in the config of the 1.3 people using it.
