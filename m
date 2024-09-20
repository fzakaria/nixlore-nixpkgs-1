From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: include dart SDK builder by default
Date: Fri, 20 Sep 2024 19:57:16 +0000
Message-ID: <343337.rc1769187731@nixpkgs.nixlore.dev>
In-Reply-To: <343337.rc1769184142@nixpkgs.nixlore.dev>
References: <343337@nixpkgs.nixlore.dev> <343337.rc1769184142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343337#discussion_r1769187731
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -17,7 +17,22 @@
>  , sourceRoot ? "source"
>  , packageRoot ? (lib.removePrefix "/" (lib.removePrefix "source" sourceRoot))
>  , gitHashes ? { }
> -, sdkSourceBuilders ? { }
> +, sdkSourceBuilders ? {

Could do that, I didn't do that to be able to remove the `dart` attribute. But I don't think there's a situation where that would be useful, right?
