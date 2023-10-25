From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 14:03:37 +0000
Message-ID: <263308.rc1371828054@nixpkgs.nixlore.dev>
In-Reply-To: <263308.rc1371782810@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.rc1371782810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371828054
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/plugins/nixops-vbox.nix b/pkgs/applications/networking/cluster/nixops/plugins/nixops-vbox.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [
> +    nixops
> +  ];
> +
> +  pythonImportsCheck = [ "nixopsvbox" ];
> +
> +  meta = with lib; {
> +    description = "";

Fixed.
