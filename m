From: "viktornordling" <viktornordling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.prometheus-pandas: init at 0.3.2
Date: Mon, 30 Oct 2023 10:37:34 +0000
Message-ID: <264268.rc1375996932@nixpkgs.nixlore.dev>
In-Reply-To: <264268.rc1375920654@nixpkgs.nixlore.dev>
References: <264268@nixpkgs.nixlore.dev> <264268.rc1375920654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264268#discussion_r1375996932
X-GitHub-Login: viktornordling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-pandas/default.nix b/pkgs/development/python-modules/prometheus-pandas/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    doCheck = false;
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/dcoles/prometheus-pandas";
> +      license = licenses.mit;
> +      description = "Pandas integration for Prometheus.";
> +      # makefu is not the real maintainer
> +      maintainers = with maintainers; [viktornordling];

Ha yeah sorry, this was a leftover from copy pasta. Literally had the removal of that line in my git diff, but hadn't pushed it. 🤦  Cleaning it up!
