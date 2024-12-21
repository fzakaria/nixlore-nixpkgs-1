From: "kraanzu" <kraanzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit-extras: init at 0.2.0
Date: Sat, 21 Dec 2024 15:20:11 +0000
Message-ID: <367067.rc1894645406@nixpkgs.nixlore.dev>
In-Reply-To: <367067.rc1894642802@nixpkgs.nixlore.dev>
References: <367067@nixpkgs.nixlore.dev> <367067.rc1894642802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367067#discussion_r1894645406
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit-extras/package.nix b/pkgs/by-name/do/dooit-extras/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "dooit-extras";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "dooit-org";
> +    repo = "dooit-extras";
> +    rev = "refs/tags/v${version}";

Hmm...looks like it wont work without the `rev` tag, why did you switch to `tag` though? The rev version was done in `dooit` so I went with that :)
