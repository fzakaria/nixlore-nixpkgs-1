From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentrack: 2022.3.0 -> 2023.3.0
Date: Wed, 23 Oct 2024 10:30:04 +0000
Message-ID: <349971.rc1812447674@nixpkgs.nixlore.dev>
In-Reply-To: <349971.patch.77009d21ede7@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev> <349971.patch.77009d21ede7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971#discussion_r1812447674
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
> @@ -74,6 +88,7 @@ in
>        mainProgram = "opentrack";
>        changelog = "https://github.com/opentrack/opentrack/releases/tag/${version}";
>        license = licenses.isc;
> +      platforms = platforms.x86_64;

This line should then be removed again.
