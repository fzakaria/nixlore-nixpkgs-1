From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 15:47:02 +0000
Message-ID: <354733.rc1935846642@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1935128806@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1935128806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1935846642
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

Many didn't have any effective changelog, and none had it as a separate file, so added the release tag URL to the ones that weren't just a single tag of "init".
