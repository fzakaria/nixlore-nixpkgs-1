From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Mon, 07 Apr 2025 11:42:09 +0000
Message-ID: <370473.rc2031060344@nixpkgs.nixlore.dev>
In-Reply-To: <370473.rc2030912792@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev> <370473.rc2030912792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#discussion_r2031060344
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.10.1";
> +  src = fetchFromGitHub {
> +    owner = "sabre-io";
> +    repo = "Baikal";
> +    tag = version;
> +    hash = "sha256-YQQwTdwfHQZdUhO5HbScj/Bl8ype7TtPI3lHjvz2k04=";
> +  };
> +  # It doesn't provide a composer.lock file, we have to generate manually.

I have asked upstream, but upstream hasn't updated for 4 months.

https://github.com/sabre-io/Baikal/pull/1301
