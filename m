From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Fri, 15 Mar 2024 16:42:15 +0000
Message-ID: <296127.rc1526561029@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1526543965@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1526543965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1526561029
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
> +  binpath = makeBinPath deps;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "ProtonMail-desktop";
> +  baseUrl = "https://proton.me/download/mail/linux/";
> +  version = "beta";

Can also be gotten from https://github.com/ProtonMail/inbox-desktop/releases, SHA256 matches exactly with `proton-mail_1.0.0_amd64.deb`
