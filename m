From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubedock: init at 0.14.1
Date: Sun, 19 Nov 2023 16:40:32 +0000
Message-ID: <268352.rc1398444288@nixpkgs.nixlore.dev>
In-Reply-To: <268352.patch.cbc2d7cbfe96@nixpkgs.nixlore.dev>
References: <268352@nixpkgs.nixlore.dev> <268352.patch.cbc2d7cbfe96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268352#discussion_r1398444288
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubedock/default.nix b/pkgs/development/tools/kubedock/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  CGO_ENABLED = 0;
> +
> +  meta = with lib; {
> +    description = "Minimal implementation of the Docker API that will orchestrate containers on a Kubernetes cluster";
> +    homepage = "https://github.com/joyrex2001/kubedock";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mausch ];

```suggestion
    maintainers = with maintainers; [ mausch ];
    mainProgram = "kubedock";
```
