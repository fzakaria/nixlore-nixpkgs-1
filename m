From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Sat, 02 Nov 2024 09:01:26 +0000
Message-ID: <326772.rc1826530238@nixpkgs.nixlore.dev>
In-Reply-To: <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1826530238
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  meta = {
> +    description = "Scheme interpreter intended as an extension language for other applications";
> +    longDescription = ''
> +      s7 is a Scheme interpreter intended as an extension language for other
> +      applications. It exists as just two files, s7.c and s7.h, that want
> +      only to disappear into someone else's source tree. There are no
> +      libraries, no run-time init files, and no configuration scripts. It can

«no libraries» no longer reflects the installed reality, right?
