From: "clot27" <clot27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _64gram: init at 1.1.15
Date: Tue, 02 Apr 2024 10:57:10 +0000
Message-ID: <294909.rc1547627706@nixpkgs.nixlore.dev>
In-Reply-To: <294909.rc1546572901@nixpkgs.nixlore.dev>
References: <294909@nixpkgs.nixlore.dev> <294909.rc1546572901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294909#discussion_r1547627706
X-GitHub-Login: clot27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An unofficial Telegram Desktop providing Windows 64bit build and extra features";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;
> +    homepage = "https://github.com/TDesktop-x64/tdesktop";
> +    changelog = "https://github.com/TDesktop-x64/tdesktop/releases/tag/v${version}";
> +    maintainers = with maintainers; [ clot27 ];

Done!
