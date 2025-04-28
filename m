From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 15:32:17 +0000
Message-ID: <400088.rc2063936149@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2063620540@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2063620540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2063936149
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix b/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "CUSF standalone predictor";
> +    homepage = "https://github.com/darksidelemm/cusf_predictor_wrapper";
> +    license = lib.licenses.gpl3;

How do we want to resolve the different files having different licenses? Is it safe to use gpl3only since that's what the overarching repo is marked as?
