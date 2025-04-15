From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 15 Apr 2025 16:20:52 +0000
Message-ID: <398667.rc2045010840@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2044888767@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2044888767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2045010840
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane-agent/package.nix b/pkgs/by-name/he/headplane-agent/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.5.10";
> +in
> +buildGoModule {
> +  pname = "hp_agent";
> +  src = fetchFromGitHub {
> +    repo = "headplane";
> +    owner = "tale";
> +    rev = version;

Yep: https://github.com/NixOS/nixpkgs/actions/runs/14474373880/job/40596271592?pr=398667
