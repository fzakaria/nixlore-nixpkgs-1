From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Mon, 04 Nov 2024 17:13:32 +0000
Message-ID: <347640.rc1828088113@nixpkgs.nixlore.dev>
In-Reply-To: <347640.rc1826975516@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.rc1826975516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1828088113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --fish <($out/bin/git-dummy --show-completion fish) \
> +      --zsh <($out/bin/git-dummy --show-completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/initialcommit-com/git-dummy";
> +    description = "Generate dummy Git repositories populated with the desired number of commits, branches, and structure";
> +    license = licenses.gpl2;

Its gpl2 on master now https://github.com/initialcommit-com/git-sim/blob/main/pyproject.toml#L27

Since there is no mention of later or plus, it is only.
