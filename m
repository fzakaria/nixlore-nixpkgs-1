From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] indico: init at 3.3.2
Date: Thu, 09 May 2024 17:44:41 +0000
Message-ID: <309071.rc1595779552@nixpkgs.nixlore.dev>
In-Reply-To: <309071.patch.b270031a32c7@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev> <309071.patch.b270031a32c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071#discussion_r1595779552
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/indico/package.nix b/pkgs/by-name/in/indico/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +  pname = "indico";
> +  version = "3.3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "indico";
> +    repo = "indico";
> +    rev = "v${version}";

use `finalAttrs.version` (+ others below)
