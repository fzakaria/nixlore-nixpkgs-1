From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Wed, 10 Jan 2024 14:02:28 +0000
Message-ID: <279891.rc1447428095@nixpkgs.nixlore.dev>
In-Reply-To: <279891.rc1447342818@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.rc1447342818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1447428095
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rosa/default.nix b/pkgs/applications/networking/cluster/rosa/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "CLI for the Red Hat OpenShift Service on AWS";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/openshift/rosa";
> +    maintainers = with maintainers; [ jfchevrette ];
> +    platforms = platforms.all;
> +  };
> +}
> +

removed in c6751b0
