From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 02 Jul 2024 02:32:18 +0000
Message-ID: <323927.rc1661736343@nixpkgs.nixlore.dev>
In-Reply-To: <323927.r2152541122@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.r2152541122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1661736343
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/llm/aider/default.nix b/pkgs/tools/llm/aider/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "aider";
> +  version = "0.41.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "paul-gauthier";
> +    repo = "aider";
> +    rev = "v${version}";
> +    sha256 = "sha256-OD2xGQvYFyiAnkRtb0VczGLvgWmW45n0HzdHoLLMdHY=";

```suggestion
    hash = "sha256-OD2xGQvYFyiAnkRtb0VczGLvgWmW45n0HzdHoLLMdHY=";
```
