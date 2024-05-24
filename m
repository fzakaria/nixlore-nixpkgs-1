From: "estka" <estka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kube-state-metrics: init at 2.12.0
Date: Fri, 24 May 2024 11:47:48 +0000
Message-ID: <314208.rc1613351111@nixpkgs.nixlore.dev>
In-Reply-To: <314208.patch.e20a245c698e@nixpkgs.nixlore.dev>
References: <314208@nixpkgs.nixlore.dev> <314208.patch.e20a245c698e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314208#discussion_r1613351111
X-GitHub-Login: estka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-state-metrics/package.nix b/pkgs/by-name/ku/kube-state-metrics/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  excludedPackages = [ "./tools" ];
> +
> +  preCheck = ''
> +    rm -r tests/e2e
> +  '';
> +
> +  meta = with lib; {

Please reduce`with lib;`
