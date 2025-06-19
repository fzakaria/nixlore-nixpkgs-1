From: "pcrav0" <pcrav0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badwolf 1.3.0 to 25.05
Date: Thu, 19 Jun 2025 12:43:59 +0000
Message-ID: <418145.rc2156937605@nixpkgs.nixlore.dev>
In-Reply-To: <418145.rc2156933847@nixpkgs.nixlore.dev>
References: <418145@nixpkgs.nixlore.dev> <418145.rc2156933847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418145#discussion_r2156937605
X-GitHub-Login: pcrav0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    license = with licenses; [
> +      bsd3
> +      cc-by-sa-40
> +    ];
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      laalsaas
> +      aleksana

my bad
