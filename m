From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacebar: refactor package definitions
Date: Thu, 12 Jun 2025 15:01:57 +0000
Message-ID: <415363.rc2143004409@nixpkgs.nixlore.dev>
In-Reply-To: <415363.rc2142958928@nixpkgs.nixlore.dev>
References: <415363@nixpkgs.nixlore.dev> <415363.rc2142958928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415363#discussion_r2143004409
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacebar/package.nix b/pkgs/by-name/sp/spacebar/package.nix
> @@ -3,16 +3,17 @@
>    stdenv,
>    fetchFromGitHub,
>    apple-sdk_12,
> +  installShellFiles,

> Add `installShellFiles` to `nativeBuildInputs`

😔
