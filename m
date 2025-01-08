From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bat: 0.24.0 -> 0.25.0
Date: Wed, 08 Jan 2025 16:29:17 +0000
Message-ID: <371913.rc1907463453@nixpkgs.nixlore.dev>
In-Reply-To: <371913.rc1907443705@nixpkgs.nixlore.dev>
References: <371913@nixpkgs.nixlore.dev> <371913.rc1907443705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371913#discussion_r1907463453
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
> @@ -12,15 +11,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "sharkdp";
>      repo = "bat";
>      rev = "v${version}";
> -    hash = "sha256-1RjlJEmY/jMf0IYQbrWrT1CHFyiqgarOl72u9xjjQiQ=";
> +    hash = "sha256-82IhLhw0TdaMh21phBxcUZ5JI5xOXb0DrwnBmPwyfAQ=";
>    };

I think I took care of this, but github isn't detecting the diff correctly
