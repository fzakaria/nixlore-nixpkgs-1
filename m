From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.6.0 -> 0.6.1
Date: Thu, 17 Oct 2024 08:37:01 +0000
Message-ID: <349232.rc1804350835@nixpkgs.nixlore.dev>
In-Reply-To: <349232.patch.e1544d54e6a9@nixpkgs.nixlore.dev>
References: <349232@nixpkgs.nixlore.dev> <349232.patch.e1544d54e6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349232#discussion_r1804350835
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "qownnotes";
>      repo = "qc";
>      rev = "v${version}";
> -    hash = "sha256-+Mkg8x9f6oqPqPrk6iCHH69+k0jhQGfjtbJwJPLc7Dw=";
> +    sha256 = "sha256-D45uJk1Hb7k2qOLIbRdo0gQlPovUwcQ3rnYqhouhow0=";

```suggestion
    hash = "sha256-D45uJk1Hb7k2qOLIbRdo0gQlPovUwcQ3rnYqhouhow0=";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub

> but hash is currently preferred
