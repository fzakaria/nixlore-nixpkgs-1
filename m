From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Tue, 24 Oct 2023 23:24:20 +0000
Message-ID: <263242.rc1370933519@nixpkgs.nixlore.dev>
In-Reply-To: <263242.r1696086763@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.r1696086763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1370933519
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/monophony/default.nix b/pkgs/applications/audio/monophony/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/zehkira/monophony";
> +    description = "Monophony is a free and open source Linux app for streaming music from YouTube. It has no ads and does not require an account.";
> +    license = licenses.agpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ quadradical robert-manchester ];

please set `meta.mainProgram` if there's a main binary
