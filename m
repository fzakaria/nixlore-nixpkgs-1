From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia-sq: 1.1.0 -> 1.3.0
Date: Sun, 23 Mar 2025 17:37:53 +0000
Message-ID: <392424.rc2009176018@nixpkgs.nixlore.dev>
In-Reply-To: <392424.patch.a7c2773f5028@nixpkgs.nixlore.dev>
References: <392424@nixpkgs.nixlore.dev> <392424.patch.a7c2773f5028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392424#discussion_r2009176018
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -10,22 +10,23 @@
> [...]
> +  version = "1.3.0";
>  
>    src = fetchFromGitLab {
>      owner = "sequoia-pgp";
>      repo = "sequoia-sq";
> -    rev = "v${version}";
> -    hash = "sha256-m6uUqTXswzdtIabNgijdU54VGQSk0SkSqdh+7m1Q7RU=";
> +    tag = "v${version}";

Let's put this change, along with the `finalAttrs:` change in a separate commit please.
