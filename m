From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinymist: init at 0.11.1
Date: Wed, 27 Mar 2024 06:49:43 +0000
Message-ID: <298972.rc1540559240@nixpkgs.nixlore.dev>
In-Reply-To: <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
References: <298972@nixpkgs.nixlore.dev> <298972.patch.6200b145063f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298972#discussion_r1540559240
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub

```suggestion
, fetchFromGitHub
, darwin
```
