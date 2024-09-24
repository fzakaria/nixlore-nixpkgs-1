From: "Elias-Ainsworth" <Elias-Ainsworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mamelon: init at 3.3.5
Date: Tue, 24 Sep 2024 05:02:34 +0000
Message-ID: <343995.rc1772590117@nixpkgs.nixlore.dev>
In-Reply-To: <343995.rc1772483559@nixpkgs.nixlore.dev>
References: <343995@nixpkgs.nixlore.dev> <343995.rc1772483559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343995#discussion_r1772590117
X-GitHub-Login: Elias-Ainsworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/mamelon/default.nix b/pkgs/data/fonts/mamelon/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description = "Mamelon Hi-Regular";
> +    longDescription = ''
> +      マメロン Hi Regularは、デジタル時代の日常語と俗語の文章表現の視覚化と共有を目的とした書体です。令和2年の昨今、スマホやタブレット端末、PC環境では明朝体やゴシック体を用いることがもっぱら。そこに「丸形書体」という選択肢を導入することで、これまでアナログとデジタルの間で抜け落ちてしまっていた感情表現や、漢字が多いだけで苦痛と感じる状況に何かしらの変化が生まれることを期待しています。
> +    '';
> +    homepage = "https://moji-waku.com";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.all;
> +    maintainers = [ ];

I can maintain it. But as for the versioning, if there exists only a single version of this package...do I leave it at 1? (the version in the commit is what I now realize to be the font weight...)
