From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryptor: init at 4.1.0
Date: Thu, 11 Jul 2024 15:26:27 +0000
Message-ID: <326334.rc1674222858@nixpkgs.nixlore.dev>
In-Reply-To: <326334.patch.141645cb5f04@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev> <326334.patch.141645cb5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334#discussion_r1674222858
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "kryptor";
> +  version = "4.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "samuel-lucas6";
> +    repo = "Kryptor";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/${version}";
```
