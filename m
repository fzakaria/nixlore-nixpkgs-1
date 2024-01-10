From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Wed, 10 Jan 2024 19:18:11 +0000
Message-ID: <279891.rc1447841654@nixpkgs.nixlore.dev>
In-Reply-To: <279891.rc1447800453@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.rc1447800453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1447841654
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rosa/default.nix b/pkgs/applications/networking/cluster/rosa/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI for the Red Hat OpenShift Service on AWS";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/openshift/rosa";
> +    maintainers = with maintainers; [ jfchevrette ];
> +    platforms = platforms.all;

Changed to use `go.meta.platforms`
