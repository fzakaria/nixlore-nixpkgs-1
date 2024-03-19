From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-copilot: init at 0.5.4-beta
Date: Tue, 19 Mar 2024 12:41:45 +0000
Message-ID: <297073.rc1530286780@nixpkgs.nixlore.dev>
In-Reply-To: <297073.patch.96157bbc2fe7@nixpkgs.nixlore.dev>
References: <297073@nixpkgs.nixlore.dev> <297073.patch.96157bbc2fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297073#discussion_r1530286780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-copilot/package.nix b/pkgs/by-name/gh/gh-copilot/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      name = "darwin-amd64";
> +      hash = "0888gis7f2frziiskrws9fzfjshzydr14j8kapfqx8qcgcljb0av";
> +    };
> +    "aarch64-darwin" = {
> +      name = "darwin-arm64";
> +      hash = "1whywjjdzppswij3hrq3avgyhl363c4l5a4x5lixk9kzm3mq0qqp";
> +    };
> +  };

This should have an or unsupported system to eval on other platforms.

see https://github.com/NixOS/nixpkgs/blob/4a9a5fab1c2db1ede39ab3877c597f8ff4cae247/pkgs/applications/editors/vscode/vscode.nix#L20

You don't need to assign it to a variable here.
