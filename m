From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Thu, 22 Aug 2024 13:42:16 +0000
Message-ID: <336002.rc1727086444@nixpkgs.nixlore.dev>
In-Reply-To: <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1727086444
X-GitHub-Login: SuperSandro2000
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

We should set sourceProvenenance here
