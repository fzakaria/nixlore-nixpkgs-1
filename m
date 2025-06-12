From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bt-dualboot: init at 1.0.1
Date: Thu, 12 Jun 2025 08:32:17 +0000
Message-ID: <404468.rc2142058599@nixpkgs.nixlore.dev>
In-Reply-To: <404468.patch.fc75eedbc977@nixpkgs.nixlore.dev>
References: <404468@nixpkgs.nixlore.dev> <404468.patch.fc75eedbc977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404468#discussion_r2142058599
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bt-dualboot/package.nix b/pkgs/by-name/bt/bt-dualboot/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ${bt-dualboot}/bin/bt-dualboot --help >/dev/null
> +    touch $out
> +  '';
> +
> +  meta = {
> +    description = "Sync Bluetooth for dualboot Linux and Windows";
> +    homepage = "https://github.com/x2es/bt-dualboot";
> +    downloadPage = "https://pypi.org/project/${pname}";

Ok. Should I also not use pname in `fetchPypi`? Because since the latter also refers to pypi.org, it seems that I should use pname either in both or in none of the cases.
