From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities-cli: init at 0.0.18
Date: Fri, 23 Feb 2024 08:42:13 +0000
Message-ID: <290514.rc1500356347@nixpkgs.nixlore.dev>
In-Reply-To: <290514.patch.c22626adf93a@nixpkgs.nixlore.dev>
References: <290514@nixpkgs.nixlore.dev> <290514.patch.c22626adf93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290514#discussion_r1500356347
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-cli/package.nix b/pkgs/by-name/ne/neocities-cli/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  exes = [ "neocities" ];
> +
> +  passthru.updateScript = bundlerUpdateScript "neocities";
> +
> +  meta = with lib; {
> +    description = "The Neocities Gem - A CLI and library for using the Neocities web site API.";
> +    homepage = "https://github.com/neocities/neocities-ruby";
> +    license = licenses.unfree;

I just want to double check, if you are ok with sticking with this, there are implications of using unfree license, eg ofborg and hydra will not build such derivations.
