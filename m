From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.sendtokodi: init at 0.9.557
Date: Sun, 22 Oct 2023 12:08:49 +0000
Message-ID: <262704.rc1367893887@nixpkgs.nixlore.dev>
In-Reply-To: <262704.rc1367873493@nixpkgs.nixlore.dev>
References: <262704@nixpkgs.nixlore.dev> <262704.rc1367873493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262704#discussion_r1367893887
X-GitHub-Login: aanderse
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

you were correct to add the team 👍
