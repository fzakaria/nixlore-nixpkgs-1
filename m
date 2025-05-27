From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plink: init at 2.4.6
Date: Tue, 27 May 2025 12:06:49 +0000
Message-ID: <411057.rc2109010794@nixpkgs.nixlore.dev>
In-Reply-To: <411057.rc2108982138@nixpkgs.nixlore.dev>
References: <411057@nixpkgs.nixlore.dev> <411057.rc2108982138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411057#discussion_r2109010794
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plink/default.nix b/pkgs/development/python-modules/plink/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dependencies = [ tkinter ];
> +
> +  pythonImportsCheck = [ "plink" ];
> +
> +  meta = {
> +    description = "Full featured Tk-based knot and link editor";
> +    homepage = "https://3-manifolds.github.io/PLink";
> +    license = lib.licenses.gpl2Plus;

Ah, the `later version` part refers to v2+? Then this is fine.
