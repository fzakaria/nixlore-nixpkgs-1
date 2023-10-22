From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.sendtokodi: init at 0.9.557
Date: Sun, 22 Oct 2023 09:51:05 +0000
Message-ID: <262704.rc1367873493@nixpkgs.nixlore.dev>
In-Reply-To: <262704.patch.479480b3a0a0@nixpkgs.nixlore.dev>
References: <262704@nixpkgs.nixlore.dev> <262704.patch.479480b3a0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262704#discussion_r1367873493
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    pythonPath = "lib";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/firsttris/plugin.video.sendtokodi";
> +    description = "Plays various stream sites on Kodi using youtube-dl";
> +    license = licenses.mit;
> +    maintainers = teams.kodi.members ++ [ maintainers.pks ];

Note that I've proactively added the Kodi members as maintainers of this package. I'm happy to drop you folks though in case you don't want to be listed here and take sole ownership of this package.
