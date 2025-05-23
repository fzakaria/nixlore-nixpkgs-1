From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 1.0.2
Date: Fri, 23 May 2025 17:32:08 +0000
Message-ID: <408513.rc2105116974@nixpkgs.nixlore.dev>
In-Reply-To: <408513.rc2105101795@nixpkgs.nixlore.dev>
References: <408513@nixpkgs.nixlore.dev> <408513.rc2105101795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408513#discussion_r2105116974
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/quick-webapps"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Web applications at your fingertips";

meta.description should be meaningful and describes what the package is in one short line, not necessarily what upstream is pushing.
