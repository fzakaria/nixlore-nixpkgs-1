From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Tue, 03 Dec 2024 23:16:25 +0000
Message-ID: <356174.rc1868489289@nixpkgs.nixlore.dev>
In-Reply-To: <356174@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r1868489289
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kubernetes-validate/default.nix b/pkgs/development/python-modules/kubernetes-validate/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    wheel
> +  ];
> +
> +  meta = {
> +    description = "kubernetes-validate validates Kubernetes resource definitions against the declared Kubernetes schemas.";
> +    homepage = "https://github.com/willthames/kubernetes-validate";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ lykos153 ];

```suggestion
    maintainers = with lib.maintainers; [ lykos153 ];
    mainProgram = "kubernetes-validate";
```
