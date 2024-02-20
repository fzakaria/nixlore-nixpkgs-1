From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: 2.53.2 -> 2.53.4
Date: Tue, 20 Feb 2024 07:34:37 +0000
Message-ID: <290078.rc1495355229@nixpkgs.nixlore.dev>
In-Reply-To: <290078.patch.f844dad6ee0a@nixpkgs.nixlore.dev>
References: <290078@nixpkgs.nixlore.dev> <290078.patch.f844dad6ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290078#discussion_r1495355229
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unison/package.nix b/pkgs/by-name/un/unison/package.nix
> @@ -2,50 +2,37 @@
> [...]
> +  version = "2.53.4";
>  
>    src = fetchFromGitHub {
>      owner = "bcpierce00";
>      repo = "unison";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-H+70NZZP0cUsxetFcsjWEx2kENsgMdo/41wBwwaX6zg=";
> +    sha256 = "sha256-nFT6FjlQjh6qx0fepmT4aiQj2SxA7U/as+IU9xXNok0=";

```suggestion
    hash = "sha256-nFT6FjlQjh6qx0fepmT4aiQj2SxA7U/as+IU9xXNok0=";
```
