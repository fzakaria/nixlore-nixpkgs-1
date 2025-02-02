From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alisthelper: init at 0.2.0-unstable-2025-01-04
Date: Sun, 02 Feb 2025 01:00:20 +0000
Message-ID: <378657.rc1938375211@nixpkgs.nixlore.dev>
In-Reply-To: <378657.patch.445d9145ceea@nixpkgs.nixlore.dev>
References: <378657@nixpkgs.nixlore.dev> <378657.patch.445d9145ceea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378657#discussion_r1938375211
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alisthelper/package.nix b/pkgs/by-name/al/alisthelper/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Designed to simplify the use of the desktop version of alist";
> +    homepage = "https://github.com/Xmarmalade/alisthelper";
> +    mainProgram = "alisthelper";
> +    license = with lib.licenses; [ gpl3Plus ];
> +    maintainers = with lib.maintainers; [ ];

add yourself as a maintainer or find someone to adopt it please
