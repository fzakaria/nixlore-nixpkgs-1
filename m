From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: 1.0.4 -> 1.0.5
Date: Tue, 16 Jul 2024 14:49:09 +0000
Message-ID: <326152.rc1679558135@nixpkgs.nixlore.dev>
In-Reply-To: <326152.rc1676123625@nixpkgs.nixlore.dev>
References: <326152@nixpkgs.nixlore.dev> <326152.rc1676123625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326152#discussion_r1679558135
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -9,28 +9,29 @@
> [...]
> +        "https://github.com/ProtonMail/inbox-desktop/releases/download/${version}/Proton.Mail-darwin-${darwinArch}-${version}.zip"
> +      else
> +        "https://github.com/ProtonMail/inbox-desktop/releases/download/${version}/proton-mail_${version}_amd64.deb";
> +    sha256 =
> +      {
> +        x86_64-linux = "sha256-En5vkTHYtwN6GMgbtyhzsPqknOPRO9KlTqZfbBFaIFQ=";
> +        x86_64-darwin = universalDarwinHash;
> +        aarch64-darwin = universalDarwinHash;

Hey, I've checked this internal with the respective team (PSA: I work at proton but not on this team) and both version without "v"-prefix and universal file (or same file as x64/arm64) - so same hash will stay like this for further releases 🙏🏻
