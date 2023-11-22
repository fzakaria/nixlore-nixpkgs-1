From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pw3270: init at 5.4
Date: Wed, 22 Nov 2023 14:25:55 +0000
Message-ID: <268994.rc1402147276@nixpkgs.nixlore.dev>
In-Reply-To: <268994.rc1402127315@nixpkgs.nixlore.dev>
References: <268994@nixpkgs.nixlore.dev> <268994.rc1402127315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268994#discussion_r1402147276
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libv3270/package.nix b/pkgs/by-name/li/libv3270/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  enableParallelBuilds = true;
> +
> +  meta = with lib; {
> +    description = "3270 Virtual Terminal for GTK";
> +    homepage = "https://github.com/PerryWerneck/libv3270";
> +    license = licenses.lgpl3;

At least here the header mentions LGPL3 or later https://github.com/PerryWerneck/libv3270/blob/master/src/include/terminal.h
