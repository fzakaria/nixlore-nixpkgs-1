From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.nvm: init at 2.2.16
Date: Mon, 03 Feb 2025 13:30:53 +0000
Message-ID: <379076.rc1939382025@nixpkgs.nixlore.dev>
In-Reply-To: <379076.patch.cd0e425baa24@nixpkgs.nixlore.dev>
References: <379076@nixpkgs.nixlore.dev> <379076.patch.cd0e425baa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379076#discussion_r1939382025
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildFishPlugin rec {
> +  pname = "nvm";
> +  version = "2.2.16";
> +  src = fetchFromGitHub {
> +    owner = "jorgebucaran";
> +    repo = "nvm.fish";
> +    tag = version;
> +    sha256 = "sha256-GTEkCm+OtxMS3zJI5gnFvvObkrpepq1349/LcEPQRDo=";

use hash
