From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 22:48:47 +0000
Message-ID: <265783.rc1398282248@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398057839@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398057839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398282248
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "A LDAP connector for Bitwarden";
> +      homepage = "https://github.com/bitwarden/directory-connector";
> +      license = licenses.gpl3Only;
> +      maintainers = with maintainers; [Silver-Golden];
> +      platforms = platforms.linux;
> +      mainProgram = "${pname}";

Done
