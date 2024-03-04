From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Mon, 04 Mar 2024 19:34:20 +0000
Message-ID: <279891.rc1511696293@nixpkgs.nixlore.dev>
In-Reply-To: <279891.rc1506763035@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.rc1506763035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1511696293
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "CLI for the Red Hat OpenShift Service on AWS";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/openshift/rosa";
> +    maintainers = with maintainers; [ jfchevrette ];
> +    platforms = go.meta.platforms;

I didn't know `buildGoModule` already set that. Thank you for pointing it out! Removed in 695dccd8d4b5
