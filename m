From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badwolf 1.3.0 to 25.05
Date: Thu, 19 Jun 2025 12:42:28 +0000
Message-ID: <418145.rc2156933847@nixpkgs.nixlore.dev>
In-Reply-To: <418145.patch.82908ffcd939@nixpkgs.nixlore.dev>
References: <418145@nixpkgs.nixlore.dev> <418145.patch.82908ffcd939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418145#discussion_r2156933847
X-GitHub-Login: acid-bong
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

3. Did @Aleksanaa and @laalsaas consent to maintain it again?
