From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 00:31:35 +0000
Message-ID: <285660.rc1475367380@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475367380
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xppen/default.nix b/pkgs/tools/misc/xppen/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "XPPen driver";
> +    homepage = "https://www.xp-pen.com/";
> +    downloadPage = "https://www.xp-pen.com/download/";
> +    license = licenses.unfreeRedistributable;
> +    maintainers = [ ];

Could you add yourself as maintainer?
