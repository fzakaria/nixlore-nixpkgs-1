From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.prometheus-pandas: init at 0.3.2
Date: Mon, 30 Oct 2023 09:35:31 +0000
Message-ID: <264268.rc1375920654@nixpkgs.nixlore.dev>
In-Reply-To: <264268.patch.6583bd180ce5@nixpkgs.nixlore.dev>
References: <264268@nixpkgs.nixlore.dev> <264268.patch.6583bd180ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264268#discussion_r1375920654
X-GitHub-Login: h7x4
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

Don't know what the purpose of this comment was, but I think it's better to remove it.

```suggestion
      maintainers = with maintainers; [ viktornordling ];
```
