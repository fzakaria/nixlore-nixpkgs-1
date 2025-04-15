From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 15 Apr 2025 16:14:26 +0000
Message-ID: <398667.rc2045000257@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2044888767@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2044888767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2045000257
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

@awwpotato Thank you for the feedback!

I think it's going to fail with something like `expected a set, got a lambda function`.

Is there any way to run CI locally? I would like to avoid pushing only to see if it passes the checks.
