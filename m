From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript: minimize package-lock.json
Date: Tue, 10 Jun 2025 19:28:16 +0000
Message-ID: <414404.rc2138628858@nixpkgs.nixlore.dev>
In-Reply-To: <414404.patch.34f0b6850bc6@nixpkgs.nixlore.dev>
References: <414404@nixpkgs.nixlore.dev> <414404.patch.34f0b6850bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414404#discussion_r2138628858
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/update.bash b/pkgs/by-name/ty/typescript/update.bash
> @@ -1,16 +1,18 @@
>  cd "$PKG_DIR"
>  
>  # Update lockfile
> +rm ./package-lock.json

won't this be run every time the package is updated?
