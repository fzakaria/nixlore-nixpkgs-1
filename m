From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: 2024.02.22 -> 2025.03.02
Date: Sun, 13 Jul 2025 18:50:13 +0000
Message-ID: <414637.rc2203491941@nixpkgs.nixlore.dev>
In-Reply-To: <414637.rc2203459540@nixpkgs.nixlore.dev>
References: <414637@nixpkgs.nixlore.dev> <414637.rc2203459540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414637#discussion_r2203491941
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xed/package.nix b/pkgs/by-name/xe/xed/package.nix
> @@ -4,56 +4,92 @@
> [...]
> +    inherit mbuild;
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "mbuild"
> +      ];
> +    };
> +  };

I'm sad about being right, because I had hoped the feature would work in this case, too :D
