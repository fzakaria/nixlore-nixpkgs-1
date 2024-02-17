From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursewords: init at 1.1
Date: Sat, 17 Feb 2024 08:57:47 +0000
Message-ID: <289489.rc1493279842@nixpkgs.nixlore.dev>
In-Reply-To: <289489.patch.b6ce6ebf4262@nixpkgs.nixlore.dev>
References: <289489@nixpkgs.nixlore.dev> <289489.patch.b6ce6ebf4262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289489#discussion_r1493279842
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursewords/package.nix b/pkgs/by-name/cu/cursewords/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "cursewords";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "thisisparker";
> +    repo = pname;

this is considered anti-pattern https://github.com/NixOS/nixpkgs/issues/277994
