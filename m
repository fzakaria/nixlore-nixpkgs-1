From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetui: init at 1.5.3
Date: Thu, 26 Sep 2024 06:29:42 +0000
Message-ID: <342818.rc1776456685@nixpkgs.nixlore.dev>
In-Reply-To: <342818.rc1776281482@nixpkgs.nixlore.dev>
References: <342818@nixpkgs.nixlore.dev> <342818.rc1776281482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342818#discussion_r1776456685
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubetui/package.nix b/pkgs/by-name/ku/kubetui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "sarub0b0";
> +    repo = "kubetui";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-0K0h/MaQClJDqgF0qQO2INb+hpzxfSikAti+751MX/8=";
> +  };
> +

Done. Wait for ofborg or an darwin user to test.
