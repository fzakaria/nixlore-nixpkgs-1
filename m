From: "coryschwartz" <coryschwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space2meta: init at 0.2.0
Date: Thu, 08 May 2025 18:03:09 +0000
Message-ID: <404752.rc2080203928@nixpkgs.nixlore.dev>
In-Reply-To: <404752.rc2076570809@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev> <404752.rc2076570809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752#discussion_r2080203928
X-GitHub-Login: coryschwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/space2meta.nix b/pkgs/tools/inputmethods/interception-tools/space2meta.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "space2meta";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitLab {
> +    group = "interception";
> +    owner = "linux/plugins";
> +    repo = pname;
> +    rev = "v${version}";

:+1:
