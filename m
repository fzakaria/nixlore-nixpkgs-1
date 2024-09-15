From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Sun, 15 Sep 2024 21:41:44 +0000
Message-ID: <341856.rc1760346696@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760070840@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760070840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760346696
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manage MuseScore Libraries";
> +    homepage = "https://musescore.org/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ orivej ];
> +    platforms = platforms.linux;

Good catch!
