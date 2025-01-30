From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 15:01:59 +0000
Message-ID: <354733.rc1935762395@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1935128806@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1935128806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1935762395
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    xonsh
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command abbreviations. This expands input words as you type.";
> +    homepage = "https://github.com/xonsh/xontrib-abbrevs";

Should this be added to all of the packages?
