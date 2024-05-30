From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdt: init at 0.8.1
Date: Thu, 30 May 2024 18:05:38 +0000
Message-ID: <315942.rc1621226256@nixpkgs.nixlore.dev>
In-Reply-To: <315942.patch.7f3fcae7214f@nixpkgs.nixlore.dev>
References: <315942@nixpkgs.nixlore.dev> <315942.patch.7f3fcae7214f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315942#discussion_r1621226256
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdt/package.nix b/pkgs/by-name/md/mdt/package.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, stdenv
> +}:

```suggestion
, darwin
}:
```
