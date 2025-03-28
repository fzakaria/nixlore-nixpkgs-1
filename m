From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add package option
Date: Fri, 28 Mar 2025 06:44:53 +0000
Message-ID: <393772.rc2018013799@nixpkgs.nixlore.dev>
In-Reply-To: <393772.rc2017442583@nixpkgs.nixlore.dev>
References: <393772@nixpkgs.nixlore.dev> <393772.rc2017442583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393772#discussion_r2018013799
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/octoprint.nix b/nixos/tests/octoprint.nix
> @@ -14,6 +14,7 @@ import ./make-test-python.nix (
>          environment.systemPackages = with pkgs; [ jq ];
>          services.octoprint = {
>            enable = true;
> +          package = pkgs.octoprint;

You're probably right. I was looking at other test packages which also included the package option (e.g. https://github.com/NixOS/nixpkgs/blob/cd13997b852aeb6adf04ef63d13db8aa2822e50a/nixos/tests/akkoma.nix#L95) But I don't mind either way (and there are other tests which do not include `package`, too)
