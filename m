From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Thu, 07 Mar 2024 22:35:21 +0000
Message-ID: <277443.rc1516928097@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1516928097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mu/default.nix b/pkgs/applications/editors/mu/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "mu";
> +    rev = version;
> +    sha256 = "sha256-I38Jy1ArMUKtxCNnAFndA6fpUi0TJP+QJNlU1YzfYL8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    py.pkgs.setuptools
> +    py.pkgs.wheel

same here
