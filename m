From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Fri, 19 Dec 2025 19:03:39 +0000
Message-ID: <360310.rc2636010098@nixpkgs.nixlore.dev>
In-Reply-To: <360310.rc2636003683@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.rc2636003683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r2636010098
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqodeng-angr/default.nix b/pkgs/development/python-modules/pyqodeng-angr/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      --replace-quiet 'PySide6-Essentials' 'PySide6'
> +  '';
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pygments
> +    future

I just noticed that `pyqodeng-angr` got broken out into a new PR and merged, so this should be fixed in the existing package instead.
