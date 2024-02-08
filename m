From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: init at 0.1.2-unstable-2023-11-16
Date: Thu, 08 Feb 2024 19:16:42 +0000
Message-ID: <286320.rc1483483368@nixpkgs.nixlore.dev>
In-Reply-To: <286320.patch.cd81223afcd0@nixpkgs.nixlore.dev>
References: <286320@nixpkgs.nixlore.dev> <286320.patch.cd81223afcd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286320#discussion_r1483483368
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.1.2-unstable-2023-11-16";
> +  src = fetchFromGitHub {
> +    owner = "cloudflare";
> +    repo = "gokey";
> +    rev = "26fcef24d123e0eaf7b92224e6880f529f94aa9f";
> +    hash = "sha256-nt4fO8NKYfRkpoC1z8zDrEZC7+fo6sU/ZOHCMHIAT58=";
> +  };
> +  vendorHash = "sha256-ZDCoRE2oP8ANsu7jfLm3BMLzXdsq1dhsEigvwWgKk54=";

```suggestion

  vendorHash = "sha256-ZDCoRE2oP8ANsu7jfLm3BMLzXdsq1dhsEigvwWgKk54=";
  
```
