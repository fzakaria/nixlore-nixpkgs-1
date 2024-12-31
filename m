From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 31 Dec 2024 03:54:18 +0000
Message-ID: <367229.rc1899902649@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1899874332@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1899874332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1899902649
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -1,24 +1,31 @@
> [...]
> +  ninja,
>    getent,
>    libiconv,
>    pcre2,
> +  pkg-config,
> +  sphinx,
>    gettext,
>    ncurses,

I think it is still required for terminfo stuff so it better to keep it their just in case it causes terminfo issues.

Also on [readme section](https://github.com/fish-shell/fish-shell/?tab=readme-ov-file#dependencies) for more info why it's should be required. But I think it should be verified if it's actually needed or not, just as a suggestion. You can choose to take this advice or not, but I am not here to cause drama and I want to be friendly and not cause drama in the community.
