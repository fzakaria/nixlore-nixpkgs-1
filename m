From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: 0.1.5 -> 0.2.1
Date: Tue, 16 Jan 2024 06:55:56 +0000
Message-ID: <281249.rc1452994854@nixpkgs.nixlore.dev>
In-Reply-To: <281249.patch.0625f4b3c93c@nixpkgs.nixlore.dev>
References: <281249@nixpkgs.nixlore.dev> <281249.patch.0625f4b3c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281249#discussion_r1452994854
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/yazi/default.nix b/pkgs/applications/file-managers/yazi/default.nix
> @@ -31,16 +31,18 @@
> [...]
> -    hash = "sha256-FhKrq4N32uJRHGc0qRl+CIVNRW597jACcTFEgj8hiSE=";
> +    hash = "sha256-XdN2oP5c2lK+bR3i+Hwd4oOlccMQisbzgevHsZ8YbSQ=";
>    };
>  
> -  cargoHash = "sha256-YUymZhDp1Pjm+W6m8Vmh2AgMCdaNt6TQQpiJwSg/gPw=";
> +  cargoHash = "sha256-0JNKlzmMS5wcTW0faTnhFgNK2VHXixNnMx6ZS3eKbPA=";
> +
> +  YAZI_GEN_COMPLETIONS = true;

```suggestion
  env.YAZI_GEN_COMPLETIONS = true;
```
