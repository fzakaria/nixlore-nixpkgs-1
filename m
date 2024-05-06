From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Mon, 06 May 2024 16:07:05 +0000
Message-ID: <301260.rc1591230467@nixpkgs.nixlore.dev>
In-Reply-To: <301260.patch.185f7b4b15cc@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.patch.185f7b4b15cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1591230467
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-scripts/package.nix b/pkgs/by-name/li/linux-scripts/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    homepage = "https://www.kernel.org/";
> +    license = licenses.gpl2Only;
> +    maintainers = [ maintainers.phip1611 ];
> +    platforms = platforms.all;
> +  };
> +  nativeBuildInputs = [ makeWrapper ];
> +} ''
> +  set -euo pipefail

Changing this from the Nixpkgs defaults is probably more confusing than helpful, especially since there are no pipes or anything here.
