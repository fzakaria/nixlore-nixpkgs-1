From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sha2wordlist: init at unstable-2023-02-20
Date: Sun, 12 Nov 2023 14:13:39 +0000
Message-ID: <266727.rc1390420232@nixpkgs.nixlore.dev>
In-Reply-To: <266727.r1726268442@nixpkgs.nixlore.dev>
References: <266727@nixpkgs.nixlore.dev> <266727.r1726268442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266727#discussion_r1390420232
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sha2wordlist/default.nix b/pkgs/tools/security/sha2wordlist/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "sha2wordlist";
> +  version = "unstable-2023-02-20";
> +
> +  src = fetchFromGitHub {
> +    owner = "kirei";
> +    repo = "sha2wordlist";
> +    rev = "2017b7ac786cfb5ad7f35f3f9068333b426d65f7";
> +    sha256 = "sha256-A5KIXvwllzUcUm52lhw0QDjhEkCVTcbLQGFZWmHrFpU=";

```suggestion
    hash= "sha256-A5KIXvwllzUcUm52lhw0QDjhEkCVTcbLQGFZWmHrFpU=";
```
