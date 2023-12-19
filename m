From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Tue, 19 Dec 2023 13:04:45 +0000
Message-ID: <272092.rc1431378615@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1430655655@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1430655655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1431378615
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkclipblock/package.nix b/pkgs/by-name/gt/gtkclipblock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    substituteInPlace subprojects/funchook-helper/subprojects/funchook/CMakeLists.txt \
> +      --replace "GIT_REPOSITORY https://github.com/gdabah/distorm.git" "SOURCE_DIR ${distorm-src}"
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +
> +  meta = with lib; {
> +    description = "A hack to prevent GTK programs from interacting with the primary clipboard";

IMO one of the great strengths of nixpkgs is how much domain knowledge it contains and makes discoverable
