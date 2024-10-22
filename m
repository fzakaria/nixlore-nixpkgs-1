From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlock: 0.4.1 -> 0.5.0; sdbus-cpp_2: init at 2.0.0
Date: Tue, 22 Oct 2024 14:22:48 +0000
Message-ID: <350391.rc1810831821@nixpkgs.nixlore.dev>
In-Reply-To: <350391.rc1810721243@nixpkgs.nixlore.dev>
References: <350391@nixpkgs.nixlore.dev> <350391.rc1810721243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350391#discussion_r1810831821
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
> @@ -1,53 +1,73 @@
> [...]
> +        mainProgram = "sdbus-c++-xml2cpp";
> +      };
> +    };
> +in
> +{
> +  sdbus-cpp = generic {
> +    version = "1.5.0";
> +    rev = "v1.5.0";

Done, changed some nitpicks as well
