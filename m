From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Fri, 19 Dec 2025 19:00:45 +0000
Message-ID: <360310.rc2636003683@nixpkgs.nixlore.dev>
In-Reply-To: <360310.patch.f0f8b0d5615a@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.patch.f0f8b0d5615a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r2636003683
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

`future` no longer works with `python3.13`, so this needs angr/pyqodeng#15 (either in patch form or by waiting for a release).
