From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-zhooks: init at 0-unstable-10-31-2021
Date: Sun, 17 Mar 2024 22:32:18 +0000
Message-ID: <296562.rc1527629437@nixpkgs.nixlore.dev>
In-Reply-To: <296562@nixpkgs.nixlore.dev>
References: <296562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296562#discussion_r1527629437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zhooks/default.nix b/pkgs/shells/zsh/zhooks/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dontBuild = true;
> +  installPhase = ''
> +    install -m755 -D ${pname}.plugin.zsh --target-directory $out/${install_path}
> +  '';
> +  meta = with lib; {
> +    homepage = "https://github.com/agkozak/zhooks";
> +    license = licenses.mit;
> +    longDescription = ''

A short description should be set, too
