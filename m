From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testkube: init at 2.1.56
Date: Sun, 10 Nov 2024 02:36:33 +0000
Message-ID: <353751.rc1835564059@nixpkgs.nixlore.dev>
In-Reply-To: <353751.patch.feb8a2753c1f@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev> <353751.patch.feb8a2753c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751#discussion_r1835564059
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  subPackages = [ "cmd/kubectl-testkube" ];
> +
> +  meta = with lib; {
> +    description = "Kubernetes-native framework for test definition and execution";
> +    homepage = "https://github.com/kubeshop/testkube/";
> +    license = licenses.mit;
> +    mainProgram = "kubectl-testkube";
> +    maintainers = with maintainers; [ ];

```suggestion
  meta = {
    description = "Kubernetes-native framework for test definition and execution";
    homepage = "https://github.com/kubeshop/testkube/";
    license = lib.licenses.mit;
    mainProgram = "kubectl-testkube";
    maintainers = with lib.maintainers; [ ];
```
