From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plink: init at 2.4.6
Date: Tue, 27 May 2025 11:51:10 +0000
Message-ID: <411057.rc2108982138@nixpkgs.nixlore.dev>
In-Reply-To: <411057.patch.ed7a66fb170b@nixpkgs.nixlore.dev>
References: <411057@nixpkgs.nixlore.dev> <411057.patch.ed7a66fb170b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411057#discussion_r2108982138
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

The readme links to https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt; how did you come to gpl2Plus?
