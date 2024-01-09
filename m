From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetebase: init at 0.5.6
Date: Tue, 09 Jan 2024 16:56:41 +0000
Message-ID: <261255.rc1446357319@nixpkgs.nixlore.dev>
In-Reply-To: <261255.patch.42cfdd97df6d@nixpkgs.nixlore.dev>
References: <261255@nixpkgs.nixlore.dev> <261255.patch.42cfdd97df6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261255#discussion_r1446357319
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
> @@ -0,0 +1,38 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, openssl

```suggestion
, openssl
, darwin
```
