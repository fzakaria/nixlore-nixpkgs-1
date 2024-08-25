From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init Mobsql, Mobroute and Transito, and update Mepo
Date: Sun, 25 Aug 2024 09:03:17 +0000
Message-ID: <335613.rc1730290000@nixpkgs.nixlore.dev>
In-Reply-To: <335613.patch.dd80d6c145cc@nixpkgs.nixlore.dev>
References: <335613@nixpkgs.nixlore.dev> <335613.patch.dd80d6c145cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335613#discussion_r1730290000
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobsql/package.nix b/pkgs/by-name/mo/mobsql/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~mil";
> +    repo = "mobsql";
> +    rev = "v${version}";
> +    hash = "sha256-jPx/We8a1L9hLDgxxg/pAfBkbT+cl7l8EmruYZ4maug=";
> +  };
> +
> +  proxyVendor = true;

Why do you need it?
