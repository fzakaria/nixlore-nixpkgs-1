From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Tue, 07 Nov 2023 12:02:38 +0000
Message-ID: <264706.rc1384810178@nixpkgs.nixlore.dev>
In-Reply-To: <264706.r1717517484@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.r1717517484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1384810178
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/par2cmdline-turbo/default.nix b/pkgs/tools/networking/par2cmdline-turbo/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "par2cmdline-turbo";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "animetosho";
> +    repo = "par2cmdline-turbo";
> +    rev = "v${version}";
> +    sha256 = "sha256-+p6EeWn+tgZFRWSK4feQ4TIXJP+2iIcu9Ng0T6JNRCE=";

```suggestion
    hash = "sha256-+p6EeWn+tgZFRWSK4feQ4TIXJP+2iIcu9Ng0T6JNRCE=";
```
The hash string already describes the algorithm
