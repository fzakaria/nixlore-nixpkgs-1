From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Wed, 10 Jan 2024 18:54:42 +0000
Message-ID: <279891.rc1447800453@nixpkgs.nixlore.dev>
In-Reply-To: <279891.r1813901983@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.r1813901983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1447800453
X-GitHub-Login: AndersonTorres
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

```suggestion
```

Go does not exist on all platforms.
