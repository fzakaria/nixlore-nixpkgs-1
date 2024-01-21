From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Sun, 21 Jan 2024 04:45:51 +0000
Message-ID: <281858.rc1460717147@nixpkgs.nixlore.dev>
In-Reply-To: <281858.r1834924668@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.r1834924668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1460717147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kubernetes/18.nix b/pkgs/development/python-modules/kubernetes/18.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Kubernetes python client";
> +    homepage = "https://github.com/kubernetes-client/python";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ lsix ];

```suggestion
    maintainers = with maintainers; [ ];
```
