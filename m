From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Mon, 02 Sep 2024 22:56:28 +0000
Message-ID: <336002.rc1741276529@nixpkgs.nixlore.dev>
In-Reply-To: <336002.rc1727086444@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.rc1727086444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1741276529
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    description = "Verilog-A tool useful for compact model parameter extraction";
> +    homepage = "https://man.sr.ht/~dspom/openvaf_doc/verilogae/";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      jasonodoom
> +      jleightcap
> +    ];
> +    platforms = lib.platforms.linux;

@SuperSandro2000 please see https://github.com/NixOS/nixpkgs/blob/8625781b32ea66e7b3a6abb82b6fe3b9b7cebcd6/pkgs/development/python-modules/verilogae/default.nix#L52
