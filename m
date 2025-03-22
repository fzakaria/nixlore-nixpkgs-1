From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lime3ds: remove; azahar: init at 2120.1
Date: Sat, 22 Mar 2025 23:09:02 +0000
Message-ID: <392184.rc2008968669@nixpkgs.nixlore.dev>
In-Reply-To: <392184.rc2008963300@nixpkgs.nixlore.dev>
References: <392184@nixpkgs.nixlore.dev> <392184.rc2008963300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392184#discussion_r2008968669
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -822,6 +822,7 @@ mapAliases {
>    licensor = throw "'licensor' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
>    lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
>    lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
> +  lime3ds = throw "lime3ds is deprecated, use 'azahar' instead.";

Done.
