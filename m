From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mamelon: init at 3.3.5
Date: Thu, 31 Oct 2024 09:25:44 +0000
Message-ID: <343995.rc1824138149@nixpkgs.nixlore.dev>
In-Reply-To: <343995.patch.384ac2782e03@nixpkgs.nixlore.dev>
References: <343995@nixpkgs.nixlore.dev> <343995.patch.384ac2782e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343995#discussion_r1824138149
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/mamelon/default.nix b/pkgs/data/fonts/mamelon/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Mamelon Hi-Regular";
> +    longDescription = ''
> +      マメロン Hi Regularは、デジタル時代の日常語と俗語の文章表現の視覚化と共有を目的とした書体です。令和2年の昨今、スマホやタブレット端末、PC環境では明朝体やゴシック体を用いることがもっぱら。そこに「丸形書体」という選択肢を導入することで、これまでアナログとデジタルの間で抜け落ちてしまっていた感情表現や、漢字が多いだけで苦痛と感じる状況に何かしらの変化が生まれることを期待しています。

Split it a bit like this:

```suggestion
      マメロン Hi Regularは、デジタル時代の日常語と俗語の文章
      表現の視覚化と共有を目的とした書体です。令和2年の昨今、
      スマホやタブレット端末、PC環境では明朝体やゴシック体を
      用いることがもっぱら。そこに「丸形書体」という選択肢を
      導入することで、これまでアナログとデジタルの間で抜け
      落ちてしまっていた感情表現や、漢字が多いだけで苦痛と感じる
      状況に何かしらの変化が生まれることを期待しています。
```
