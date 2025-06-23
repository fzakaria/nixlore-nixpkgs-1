From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyviz: init at 2.0.0a2
Date: Mon, 23 Jun 2025 13:28:10 +0000
Message-ID: <331290.c2996506883@nixpkgs.nixlore.dev>
In-Reply-To: <331290@nixpkgs.nixlore.dev>
References: <331290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331290#issuecomment-2996506883
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds for me with removing this line:
> 
> ```
> ln -s $out/app/data/flutter_assets/assets/img/logo.svg $out/share/icons/hicolor/scalable/apps/keyviz.svg
> ```
> 
> and putting the following lockfile:
> 
> pubspec.lock.json
> However I'm getting a full black screen window. Is this just full broken on linux which is why you've closed the PR? ([mulaRahul/keyviz#362](https://github.com/mulaRahul/keyviz/issues/362))

Yes,that's why we closed this pr.
