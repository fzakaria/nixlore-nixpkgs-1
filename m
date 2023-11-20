From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut: init at 2.0.0
Date: Mon, 20 Nov 2023 20:10:58 +0000
Message-ID: <265978.rc1399697790@nixpkgs.nixlore.dev>
In-Reply-To: <265978.rc1399655264@nixpkgs.nixlore.dev>
References: <265978@nixpkgs.nixlore.dev> <265978.rc1399655264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265978#discussion_r1399697790
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut/package.nix b/pkgs/by-name/ut/ut/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "UT: C++20 μ(micro)/Unit Testing Framework";
> +    homepage = "https://github.com/boost-ext/ut";
> +    license = licenses.boost;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    platforms = platforms.all;
> +    mainProgram = "ut";

Oh, I actually never thought that this got committed, based on the comment. But it should only have been added if there was a binary matching 😅
