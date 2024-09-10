From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Tue, 10 Sep 2024 23:10:31 +0000
Message-ID: <334674.rc1752920198@nixpkgs.nixlore.dev>
In-Reply-To: <334674.rc1730337121@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.rc1730337121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1752920198
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-network-manager-wireguard/default.nix b/pkgs/development/python-modules/proton-vpn-network-manager-wireguard/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    # Solves Namespace NM not available
> +    gobject-introspection
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [

in general yes. If a review comment points out a systemic issue it is best to fix all occourances. Most reviewers don't have the bandwith to go thrugh the entire diff and mark each instance.
