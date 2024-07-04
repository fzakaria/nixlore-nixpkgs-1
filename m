From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooklaserver: init at 2.11.1.2
Date: Thu, 04 Jul 2024 00:05:22 +0000
Message-ID: <324410.rc1664921995@nixpkgs.nixlore.dev>
In-Reply-To: <324410.rc1664906422@nixpkgs.nixlore.dev>
References: <324410@nixpkgs.nixlore.dev> <324410.rc1664906422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324410#discussion_r1664921995
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    # OoklaServer-linux64-deb9.zip
> +    # OoklaServer-freebsd12_64.zip
> +    # OoklaServer-freebsd13_64.zip
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  version = "2.11.1.2";
> +  pname = "OoklaServer";

I do see some pname with uppercase letters, is there a standard for this?
