From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Fri, 19 Apr 2024 13:41:50 +0000
Message-ID: <301204.rc1572397838@nixpkgs.nixlore.dev>
In-Reply-To: <301204.rc1550990062@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.rc1550990062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1572397838
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
> @@ -26,6 +34,16 @@ buildGoModule rec {
> [...]
> +    postBuild = ''
> +      wrapProgram "$out/bin/vale" \
> +        --set VALE_STYLES_PATH "$out/share/vale/styles/"
> +    '';
> +  };
> +
>    meta = with lib; {
>      description = "A syntax-aware linter for prose built with speed and extensibility in mind";

Good idea, I added a small documentation
