From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certmonger: init at 0.79.19
Date: Fri, 23 Feb 2024 14:09:26 +0000
Message-ID: <290729.rc1500716684@nixpkgs.nixlore.dev>
In-Reply-To: <290729.patch.0b856ad5ff74@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev> <290729.patch.0b856ad5ff74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729#discussion_r1500716684
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certmonger/package.nix b/pkgs/by-name/ce/certmonger/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    longDescription = ''
> +      Certmonger is a service which is primarily concerned with getting your
> +      system enrolled with a certificate authority (CA) and keeping it enrolled.
> +    '';
> +    homepage = "https://pagure.io/certmonger/";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.patryk4815 ];
> +    platforms = platforms.linux;

Can you add mainProgram?
