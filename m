From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 15:55:11 +0000
Message-ID: <354733.rc1935860341@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1935770215@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1935770215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1935860341
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-subprocess
> +    xonsh
> +  ];
> +
> +  disabledTests = [
> +    "test_interpreter"

Added comment. It seems to be that the test attempts to monkeypatch a check into an object, which fails.
