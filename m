From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Sat, 03 Aug 2024 13:21:56 +0000
Message-ID: <323927.rc1702765117@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1702765117
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, python3
> +, fetchFromGitHub
> +, portaudio
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "aider";
> +  version = "0.41.0";

```suggestion
  version = "0.41.0";
  pyproject = true;
```
